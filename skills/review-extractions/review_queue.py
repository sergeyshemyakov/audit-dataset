"""Queue, memory and findings log of the review-extractions skill.

Run from the root of the dataset:

    python3 skills/review-extractions/review_queue.py plan <N> [collection] [--again]
    python3 skills/review-extractions/review_queue.py record <result.json>
    python3 skills/review-extractions/review_queue.py status
    python3 skills/review-extractions/review_queue.py attributed <report id> <repository> <commit> <path>...

A unit is one report of one collection, ``<collection>/<report id>``. ``plan``
prints the next units as JSON, ``record`` stores the outcome of one review and
appends its findings to ``findings/<collection>.md``. Nothing here writes
outside ``skills/review-extractions``.
"""

from __future__ import annotations

import argparse
import datetime
import json
import os
import re
import subprocess
import sys
from pathlib import Path

SKILL_DIR = Path(__file__).resolve().parent
ROOT = SKILL_DIR.parent.parent
sys.path.insert(0, str(ROOT))

from audit_dataset.collections import discover  # noqa: E402
from audit_dataset.summary import SCHEMA_VERSION  # noqa: E402

CONFIG_PATH = SKILL_DIR / "config.json"
STATE_PATH = SKILL_DIR / "state.json"
RANKING_PATH = SKILL_DIR / "ranking-cache.json"
FINDINGS_DIR = SKILL_DIR / "findings"

# What a finding may be about. Each of these changes the export for EVM code.
FINDING_TYPES = {
    "relevance": "report wrongly marked relevant or irrelevant",
    "path_missing": "the report scopes an EVM path the repo does not record",
    "path_extra": "the repo records an EVM path the report does not scope",
    "path_wrong": "an EVM path is recorded under the wrong path or repository",
    "revision": "a wrong, missing or extra revision of an EVM path",
    "kind": "a path kind that flips to or from evm",
    "major_findings": "a different set of major_finding_ids",
    "unlisted": "a different value of unlisted",
    "dependencies": "a different value of dependencies",
    "not_audited": "an exclusion the repo misses, or records without support",
    "missing_entry": "a report file without an entry in the summary",
}
FINDING_FIELDS = ("repo_says", "report_says", "quote", "proposed_change")
MAX_ATTEMPTS = 2  # a failed unit is retried once


def load_json(path: Path, default):
    return json.loads(path.read_text()) if path.is_file() else default


def save_state(state: dict) -> None:
    state["units"] = dict(sorted(state["units"].items()))
    STATE_PATH.write_text(json.dumps(state, indent=2, ensure_ascii=False) + "\n")


def load_state() -> dict:
    state = load_json(STATE_PATH, {})
    state.setdefault("units", {})
    return state


def dataset_commit() -> str:
    return subprocess.run(
        ["git", "rev-parse", "HEAD"], cwd=ROOT, capture_output=True, text=True, check=True
    ).stdout.strip()


def today() -> str:
    return datetime.date.today().isoformat()


def load_collections() -> dict[str, dict]:
    """Every collection on the latest summary schema, with its reports in summary order."""
    found = {}
    for collection in discover(ROOT):
        summary = json.loads(collection.summary_path.read_text())
        if summary.get("schema_version") != SCHEMA_VERSION:
            continue
        known = {report["report_file"] for report in summary["reports"]}
        on_disk = sorted(
            path.relative_to(collection.reports_dir).as_posix()
            for path in collection.reports_dir.rglob("*.md")
        )
        found[collection.name] = {
            "reports": summary["reports"],
            "missing": [name for name in on_disk if name not in known],
        }
    return found


def dashboard_citations() -> dict | None:
    """Per collection and per unit, how many deployed units of the dashboard cite it."""
    config = load_json(CONFIG_PATH, {})
    checkout = Path(os.path.expanduser(config.get("dashboard_checkout", "")))
    files = sorted(checkout.glob(config.get("coverage_glob", ""))) if checkout.is_dir() else []
    if not files:
        return None
    collections: dict[str, int] = {}
    reports: dict[str, int] = {}
    for file in files:
        coverage = json.loads(file.read_text())
        of_report = {rid: r.get("collections", []) for rid, r in coverage.get("reports", {}).items()}
        for unit in coverage.get("units", {}).values():
            cited = unit.get("reports", [])
            touched = set()
            for rid in cited:
                for collection in of_report.get(rid, []):
                    touched.add(collection)
                    key = f"{collection}/{rid}"
                    reports[key] = reports.get(key, 0) + 1
            for collection in touched:
                collections[collection] = collections.get(collection, 0) + 1
    return {
        "computed": today(),
        "dashboard_projects": len(files),
        "collections": collections,
        "reports": reports,
    }


def load_ranking() -> tuple[dict, str]:
    """The citation counts and their source: the dashboard, the cache of the last run, or none."""
    ranking = dashboard_citations()
    if ranking is not None:
        return ranking, "dashboard"
    cached = load_json(RANKING_PATH, None)
    if cached is not None:
        return cached, "cache"
    return {"collections": {}, "reports": {}}, "none"


def ranked_units(collections: dict[str, dict]) -> tuple[list[dict], dict, str]:
    """All units in priority order, the ranking behind it, and where that came from."""
    ranking, source = load_ranking()
    order = sorted(
        collections,
        key=lambda name: (
            -ranking["collections"].get(name, 0),
            -len(collections[name]["reports"]),
            name,
        ),
    )
    units = []
    for name in order:
        reports = collections[name]["reports"]
        cites = [ranking["reports"].get(f"{name}/{report['id']}", 0) for report in reports]
        for index in sorted(range(len(reports)), key=lambda i: (-cites[i], i)):
            units.append(
                {
                    "unit": f"{name}/{reports[index]['id']}",
                    "collection": name,
                    "id": reports[index]["id"],
                    "report_file": reports[index]["report_file"],
                    "citations": cites[index],
                }
            )
    return units, ranking, source


def next_finding_number(path: Path) -> int:
    if not path.is_file():
        return 1
    numbers = [int(n) for n in re.findall(r"^## F-(\d+)", path.read_text(), re.MULTILINE)]
    return max(numbers, default=0) + 1


def append_findings(collection: str, report_id: str, report_file: str, findings: list[dict], commit: str) -> list[str]:
    path = FINDINGS_DIR / f"{collection}.md"
    path.parent.mkdir(parents=True, exist_ok=True)
    number = next_finding_number(path)
    if not path.is_file():
        path.write_text(
            f"# Extraction review findings: {collection}\n\n"
            "Logged by the `review-extractions` skill. Nothing here has been applied to "
            "`audit-summary.json`.\nAfter handling a finding, change `open` in its heading "
            "to `fixed` or `rejected`.\n"
        )
    report_link = os.path.relpath(ROOT / collection / "reports" / report_file, path.parent)
    ids = []
    with path.open("a") as out:
        for finding in findings:
            fid = f"F-{number:03d}"
            number += 1
            ids.append(fid)
            where = " · ".join(f"`{finding[k]}`" for k in ("repository", "path") if finding.get(k))
            lines = [
                "",
                f"## {fid} · open",
                "",
                f"- Report: `{report_id}` ([{report_file}](<{report_link}>))",
                f"- Type: `{finding['type']}` ({FINDING_TYPES[finding['type']]})",
            ]
            if where:
                lines.append(f"- Where: {where}")
            lines += [
                f"- Logged: {today()} at dataset commit `{commit[:10]}`",
                f"- Repo says: {finding['repo_says'].strip()}",
                f"- Report says: {finding['report_says'].strip()}",
                "- Quote:",
                *[f"  > {line}" for line in finding["quote"].strip().splitlines()],
                f"- Proposed change: {finding['proposed_change'].strip()}",
            ]
            out.write("\n".join(lines) + "\n")
    return ids


def log_missing_entries(state: dict, collections: dict[str, dict], names: list[str], commit: str) -> list[str]:
    """Report files that the summary does not mention are findings by themselves."""
    logged = []
    for name in names:
        for report_file in collections[name]["missing"]:
            key = f"{name}/file:{report_file}"
            if key in state["units"]:
                continue
            finding = {
                "type": "missing_entry",
                "repo_says": "`audit-summary.json` has no entry whose `report_file` is this file.",
                "report_says": "The file is in the collection's `reports` directory.",
                "quote": "(none: the report was not read)",
                "proposed_change": "Extract the report with the `audit-extract` skill and add its entry.",
            }
            ids = append_findings(name, "(no entry)", report_file, [finding], commit)
            state["units"][key] = {
                "reviews": 1, "last_review": today(), "dataset_commit": commit,
                "outcome": "findings", "findings": 1, "finding_ids": ids,
            }
            logged.append(key)
    return logged


def cmd_plan(args) -> None:
    if args.count < 1:
        sys.exit("the number of reports must be at least 1")
    state = load_state()
    collections = load_collections()
    if args.collection and args.collection not in collections:
        sys.exit(
            f"unknown collection {args.collection!r} (or its summary is not on schema "
            f"{SCHEMA_VERSION}); known: {', '.join(sorted(collections))}"
        )
    units, ranking, source = ranked_units(collections)
    if source == "dashboard":
        RANKING_PATH.write_text(json.dumps(ranking, indent=2, sort_keys=True) + "\n")
    if args.collection:
        units = [unit for unit in units if unit["collection"] == args.collection]

    def record(unit):
        return state["units"].get(unit["unit"], {})

    if args.again:
        # Fewest reviews first, so repeated runs walk through one pass after another.
        order = sorted(range(len(units)), key=lambda i: (record(units[i]).get("reviews", 0), i))
        queue = [units[i] for i in order]
    else:
        fresh = [u for u in units if not record(u).get("reviews") and not record(u).get("attempts")]
        retry = [
            dict(u, retry=True) for u in units
            if not record(u).get("reviews") and 0 < record(u).get("attempts", 0) < MAX_ATTEMPTS
        ]
        queue = fresh + retry
    chosen = queue[: args.count]
    commit = dataset_commit()
    missing = log_missing_entries(
        state, collections, list(dict.fromkeys(unit["collection"] for unit in chosen)), commit
    )
    save_state(state)
    print(json.dumps(
        {
            "dataset_commit": commit,
            "ranking_source": source,
            "units": chosen,
            "queue_length": len(queue),
            "missing_entries_logged": missing,
        },
        indent=2, ensure_ascii=False,
    ))


def result_problems(result: dict, collections: dict[str, dict]) -> list[str]:
    problems = []
    collection, report_id = result.get("collection"), result.get("id")
    reports = {r["id"] for r in collections.get(collection, {}).get("reports", [])}
    if report_id not in reports:
        return [f"no report {report_id!r} in collection {collection!r}"]
    outcome, findings = result.get("outcome"), result.get("findings", [])
    if outcome not in ("clean", "findings", "failed"):
        problems.append("outcome must be clean, findings or failed")
    if not isinstance(findings, list):
        return problems + ["findings must be a list"]
    if (outcome == "findings") != bool(findings):
        problems.append("findings must be non-empty exactly when outcome is findings")
    if outcome == "failed" and not (isinstance(result.get("reason"), str) and result["reason"].strip()):
        problems.append("a failed result needs a reason")
    for index, finding in enumerate(findings):
        if not isinstance(finding, dict):
            problems.append(f"findings[{index}] must be an object")
            continue
        if finding.get("type") not in FINDING_TYPES or finding.get("type") == "missing_entry":
            problems.append(f"findings[{index}].type {finding.get('type')!r} is not a significant finding type")
        for field in FINDING_FIELDS:
            if not (isinstance(finding.get(field), str) and finding[field].strip()):
                problems.append(f"findings[{index}].{field} must be a non-empty string")
    return problems


def cmd_record(args) -> None:
    result = json.loads(Path(args.result).read_text())
    collections = load_collections()
    problems = result_problems(result, collections)
    if problems:
        sys.exit("result rejected:\n- " + "\n- ".join(problems))
    state = load_state()
    collection, report_id = result["collection"], result["id"]
    key = f"{collection}/{report_id}"
    entry = state["units"].setdefault(key, {"reviews": 0})
    commit = dataset_commit()
    entry.update({"last_review": today(), "dataset_commit": commit, "outcome": result["outcome"]})
    if result["outcome"] == "failed":
        entry["attempts"] = entry.get("attempts", 0) + 1
        entry["reason"] = result["reason"].strip()
        message = f"{key}: failed (attempt {entry['attempts']})"
    else:
        report_file = next(r["report_file"] for r in collections[collection]["reports"] if r["id"] == report_id)
        ids = append_findings(collection, report_id, report_file, result.get("findings", []), commit)
        entry["reviews"] = entry.get("reviews", 0) + 1
        entry["findings"] = len(ids)
        entry["finding_ids"] = ids
        entry.pop("attempts", None)
        entry.pop("reason", None)
        message = f"{key}: {len(ids)} finding(s) logged {' '.join(ids)}".rstrip()
    save_state(state)
    print(message)


def cmd_status(args) -> None:
    state = load_state()
    collections = load_collections()
    units, ranking, source = ranked_units(collections)
    rows: dict[str, dict] = {}
    for unit in units:
        row = rows.setdefault(unit["collection"], {"reports": 0, "reviewed": 0, "findings": 0, "failed": 0})
        entry = state["units"].get(unit["unit"], {})
        row["reports"] += 1
        row["reviewed"] += 1 if entry.get("reviews") else 0
        row["failed"] += 1 if not entry.get("reviews") and entry.get("attempts") else 0
    for name, row in rows.items():
        # Counted from the findings file, which the user edits by hand.
        path = FINDINGS_DIR / f"{name}.md"
        text = path.read_text() if path.is_file() else ""
        row["findings"] = len(re.findall(r"^## F-\d+ · open", text, re.MULTILINE))
    cites = ranking["collections"]
    print(f"ranking: {source}")
    print(f"{'collection':24} {'cited by':>8} {'reports':>8} {'reviewed':>9} {'open':>9} {'failed':>7}")
    for name, row in rows.items():
        print(f"{name:24} {cites.get(name, 0):>8} {row['reports']:>8} {row['reviewed']:>9} {row['findings']:>9} {row['failed']:>7}")
    total = sum(row["reports"] for row in rows.values())
    done = sum(row["reviewed"] for row in rows.values())
    print(f"\n{done} of {total} reports reviewed, {total - done} remaining")
    given_up = [
        key for key, entry in state["units"].items()
        if not entry.get("reviews") and entry.get("attempts", 0) >= MAX_ATTEMPTS
    ]
    if given_up:
        print("failed twice, only reviewed again with --again: " + ", ".join(given_up))


def cmd_attributed(args) -> None:
    """How the export labels files for one report at one commit."""
    index = json.loads((ROOT / "audit-index.json").read_text())
    snapshot = index["repositories"].get(args.repository, {}).get(args.commit)
    audit = (snapshot or {}).get("audits", {}).get(args.report, {})
    excluded = audit.get("excluded", [])
    for path in args.paths:
        covering = [p for p in audit.get("listed", {}) if path == p or path.startswith(p + "/")]
        if any(path == p or path.startswith(p + "/") for p in excluded):
            label = "excluded"
        elif covering:
            label = "listed" if path in covering else f"listed (under {covering[0]})"
        else:
            label = next((k for k in ("implied", "included", "visible") if path in audit.get(k, [])), "absent")
        if label.startswith("listed (") and snapshot and path not in snapshot["files"]:
            label = "absent"  # a directory scope covers no tests, mocks or scripts
        print(f"{label}\t{path}")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    commands = parser.add_subparsers(dest="command", required=True)
    plan = commands.add_parser("plan", help="print the next units to review")
    plan.add_argument("count", type=int)
    plan.add_argument("collection", nargs="?")
    plan.add_argument("--again", action="store_true", help="include reports that were already reviewed")
    plan.set_defaults(run=cmd_plan)
    record = commands.add_parser("record", help="store the result of one review")
    record.add_argument("result")
    record.set_defaults(run=cmd_record)
    status = commands.add_parser("status", help="show progress per collection")
    status.set_defaults(run=cmd_status)
    attributed = commands.add_parser("attributed", help="how the export labels files for a report at a commit")
    attributed.add_argument("report")
    attributed.add_argument("repository")
    attributed.add_argument("commit")
    attributed.add_argument("paths", nargs="+")
    attributed.set_defaults(run=cmd_attributed)
    args = parser.parse_args()
    args.run(args)


if __name__ == "__main__":
    main()

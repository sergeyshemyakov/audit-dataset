"""Canonical repository ids and the ``repositories.json`` registry.

A repository id is derived from its URL by one rule so that every collection
names the same repository the same way:

- GitHub repositories: ``owner/repo`` (``.git`` suffix and trailing slash stripped).
- GitHub gists: ``gist/<owner>/<id>``.
- Other hosts: ``<host>/<path>`` such as ``gitlab.com/owner/repo``.

The registry lists every repository referenced by any collection, in a summary or
as a submodule its audited code imports from, with its URL
and, when GitHub reports it as a fork, the canonical id of its parent under
``fork_of``. Lineage is a property of a repository, not of a report, which is why
it lives here and not in the summaries. Parents appear in the registry even when
no collection references them. Entries marked ``"manual": true`` are preserved
across regenerations; use them for copies that are forks in substance but not on
GitHub.
"""

from __future__ import annotations

import json
import subprocess
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from typing import Any
from urllib.parse import urlsplit

from . import DatasetError
from .collections import Collection

REGISTRY_NAME = "repositories.json"
REGISTRY_SCHEMA_VERSION = "1.0.0"
# Concurrent `gh api` calls when lineage is looked up.
LOOKUP_WORKERS = 8


def canonical_repository_id(url: str) -> str:
    if not isinstance(url, str) or not url.strip():
        raise DatasetError("repository url must be a non-empty string")
    value = url.strip()
    if "://" not in value:
        value = "https://" + value
    parts = urlsplit(value)
    host = (parts.hostname or "").lower()
    if host.startswith("www."):
        host = host[4:]
    segments = [segment for segment in parts.path.split("/") if segment]
    if not segments:
        raise DatasetError(f"repository url has no path: {url!r}")
    if segments[-1].endswith(".git"):
        segments[-1] = segments[-1][: -len(".git")]
    if host == "github.com":
        if len(segments) < 2:
            raise DatasetError(f"github url must name owner and repository: {url!r}")
        return f"{segments[0]}/{segments[1]}"
    if host == "gist.github.com":
        if len(segments) < 2:
            raise DatasetError(f"gist url must name owner and id: {url!r}")
        return f"gist/{segments[0]}/{segments[1]}"
    if not host:
        raise DatasetError(f"repository url has no host: {url!r}")
    return "/".join([host, *segments])


def is_github(repository_id: str) -> bool:
    return repository_id.count("/") == 1 and not repository_id.startswith("gist/")


def github_url(repository_id: str) -> str:
    return f"https://github.com/{repository_id}"


def repository_url(repository_id: str) -> str:
    """The URL a canonical id determines; GitHub owners never contain a dot, hosts always do."""
    segments = repository_id.split("/")
    if "." in segments[0]:
        return f"https://{repository_id}"
    if segments[0] == "gist" and len(segments) == 3:
        return f"https://gist.github.com/{segments[1]}/{segments[2]}"
    return f"https://github.com/{repository_id}"


# --- Registry -----------------------------------------------------------------


def load_registry(path: Path) -> dict[str, dict[str, Any]]:
    if not path.is_file():
        return {}
    data = json.loads(path.read_text(encoding="utf-8"))
    repositories = data.get("repositories", {})
    return repositories if isinstance(repositories, dict) else {}


def github_parent(repository_id: str) -> tuple[str | None, str | None]:
    """``(parent id, error)`` for a GitHub repository, via the authenticated gh CLI."""
    try:
        result = subprocess.run(
            ["gh", "api", f"repos/{repository_id}", "--jq",
             '{fork: .fork, parent: (.parent.html_url // "")}'],
            capture_output=True, text=True, check=False,
        )
    except FileNotFoundError:
        return None, "gh not found"
    if result.returncode != 0:
        lines = result.stderr.strip().splitlines()
        return None, lines[-1] if lines else "gh api failed"
    payload = json.loads(result.stdout)
    if payload.get("fork") and payload.get("parent"):
        return canonical_repository_id(payload["parent"]), None
    return None, None


def github_name(repository_id: str) -> tuple[str | None, str | None]:
    """``(owner/repo as GitHub spells it today, error)``, via the authenticated gh CLI.

    A URL found in a ``.gitmodules`` may spell the owner in another letter case
    or name a repository that was renamed since; GitHub answers both with the
    current name.
    """
    try:
        result = subprocess.run(
            ["gh", "api", f"repos/{repository_id}", "--jq", ".full_name"],
            capture_output=True, text=True, check=False,
        )
    except FileNotFoundError:
        return None, "gh not found"
    name = result.stdout.strip()
    if result.returncode != 0 or name.count("/") != 1:
        lines = result.stderr.strip().splitlines()
        return None, lines[-1] if lines else "gh api failed"
    return name, None


def referenced_repositories(collections: list[Collection]) -> dict[str, str]:
    """``{id: url}`` over every report of every collection, and over the submodules
    their manifests record as dependencies."""
    from .manifest import read_manifest
    from .summary import read_summary

    referenced: dict[str, str] = {}
    for collection in collections:
        summary = read_summary(collection)
        for report in summary["reports"]:
            for repository in report["repositories"]:
                referenced.setdefault(repository["id"], repository["url"].strip())
    for collection in collections:
        if collection.manifest_path.is_file():
            for repository_id, entry in read_manifest(collection).get("dependencies", {}).items():
                referenced.setdefault(repository_id, entry["url"])
    return referenced


def build_registry(
    referenced: dict[str, str],
    previous: dict[str, dict[str, Any]],
    lookup: bool,
    refresh: bool = False,
) -> tuple[dict[str, dict[str, Any]], list[str]]:
    """The registry of the referenced repositories and their fork parents.

    GitHub is asked for the lineage of a repository only when the previous
    registry does not list it: lineage rarely changes, and a repository that has
    been deleted or made private would fail the same way on every run.
    ``refresh`` asks again for every repository. The lookups of one round run
    side by side; parents they reveal form the next round.
    """
    registry: dict[str, dict[str, Any]] = {}
    warnings: list[str] = []
    seen: set[str] = set()
    pending = sorted(referenced)
    while pending:
        current = [repository_id for repository_id in dict.fromkeys(pending) if repository_id not in seen]
        seen.update(current)
        asked = [
            repository_id for repository_id in current
            if lookup and is_github(repository_id)
            and not previous.get(repository_id, {}).get("manual")
            and (refresh or repository_id not in previous)
        ]
        with ThreadPoolExecutor(LOOKUP_WORKERS) as pool:
            answers = dict(zip(asked, pool.map(github_parent, asked)))
        pending = []
        for repository_id in current:
            old = previous.get(repository_id, {})
            url = referenced.get(repository_id) or old.get("url") or github_url(repository_id)
            entry: dict[str, Any] = {"url": url}
            if old.get("manual"):
                entry = dict(old)
            elif repository_id in answers:
                parent, error = answers[repository_id]
                if error:
                    warnings.append(f"{repository_id}: {error}")
                    if "fork_of" in old:
                        entry["fork_of"] = old["fork_of"]
                elif parent:
                    entry["fork_of"] = parent
            elif "fork_of" in old:
                entry["fork_of"] = old["fork_of"]
            registry[repository_id] = entry
            parent = entry.get("fork_of")
            if parent and parent not in seen:
                pending.append(parent)
        pending.sort()
    for repository_id, old in previous.items():
        if old.get("manual") and repository_id not in registry:
            registry[repository_id] = dict(old)
    return dict(sorted(registry.items())), warnings


def update_registry(
    root: Path, collections: list[Collection], lookup: bool, refresh: bool = False
) -> tuple[Path, int, int, list[str]]:
    """Rebuild ``repositories.json``; returns path, repository count, fork count, warnings."""
    path = root / REGISTRY_NAME
    registry, warnings = build_registry(
        referenced_repositories(collections), load_registry(path), lookup, refresh
    )
    path.write_text(
        json.dumps({"schema_version": REGISTRY_SCHEMA_VERSION, "repositories": registry}, indent=2)
        + "\n",
        encoding="utf-8",
    )
    forks = sum(1 for entry in registry.values() if entry.get("fork_of"))
    return path, len(registry), forks, warnings

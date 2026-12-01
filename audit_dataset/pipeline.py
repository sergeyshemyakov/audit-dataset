"""Run every post-extraction step for one or more collections, in order.

``render``, ``fetch``, ``format`` and ``index`` work on one collection each;
``repositories`` and ``export`` read the whole dataset. A run over several
collections therefore does the per-collection steps for all of them first and
the two dataset-wide steps once at the end.
"""

from __future__ import annotations

from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

from .collections import Collection, discover
from .export import export_dataset
from .fetch import fetch_collection
from .format import format_collections
from .index import index_collection
from .render import render_collection
from .repositories import update_registry
from . import DatasetError

# Fetching waits on the network and on git, so collections are fetched side by
# side. Formatting already uses every core for one collection and stays serial.
DEFAULT_JOBS = 4


def render_and_fetch(collection: Collection) -> tuple[list[str], DatasetError | None]:
    """Render and fetch one collection; returns its output lines and its failure."""
    lines = [f"== render {collection.name}"]
    try:
        render_collection(collection)
        lines.append(f"== fetch {collection.name}")
        result = fetch_collection(collection)
    except DatasetError as error:
        return lines, error
    lines.extend(f"warning: {warning}" for warning in result.warnings)
    lines.append(
        f"{result.sources} sources, {result.files} files; skipped {result.skipped}, "
        f"unavailable {result.unavailable}, omitted files {result.omitted}"
    )
    return lines, None


def run_pipeline(
    root: Path,
    collections: list[Collection],
    lookup: bool,
    forge: str,
    refresh: bool = False,
    jobs: int = DEFAULT_JOBS,
) -> None:
    """Run the pipeline; raises when a collection fails.

    A failing collection does not stop the others, but ``repositories`` and
    ``export`` are then left out: they read every collection, and a collection
    whose summary and stored sources disagree would fail the export anyway.
    """
    if not collections:
        raise DatasetError("no collections to run the pipeline for")
    failures: dict[str, str] = {}
    fetched: list[Collection] = []
    # Output is printed in the order the collections were given, whichever finishes first.
    with ThreadPoolExecutor(max(1, min(jobs, len(collections)))) as pool:
        for collection, (lines, error) in zip(collections, pool.map(render_and_fetch, collections)):
            for line in lines:
                print(line)
            if error is None:
                fetched.append(collection)
            else:
                failures[collection.name] = str(error)
                print(f"failed {collection.name}: {error}")
    if fetched:
        print(f"== format {' '.join(collection.name for collection in fetched)}")
        # Files forge fmt cannot parse are reported there and stay as fetched.
        format_collections(root, fetched, forge, check=False)
    for collection in fetched:
        print(f"== index {collection.name}")
        count, problems = index_collection(collection)
        if problems:
            failures[collection.name] = "index problems:\n  " + "\n  ".join(problems)
            print(f"failed {collection.name}: {failures[collection.name]}")
        else:
            print(f"{count} files indexed")
    if failures:
        details = "\n".join(f"{name}: {reason}" for name, reason in failures.items())
        raise DatasetError(
            f"{len(failures)} of {len(collections)} collection(s) failed; "
            f"repositories and export were not run\n{details}"
        )
    print("== repositories")
    path, repositories, forks, warnings = update_registry(root, discover(root), lookup, refresh)
    for warning in warnings:
        print(f"warning: {warning}")
    print(f"wrote {path.name}: {repositories} repositories, {forks} with fork_of")
    print("== export")
    export_dataset(root, check=False)

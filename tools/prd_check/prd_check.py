"""Check feature PRDs and specifications against PRD v1.2.

Run from the repository root:
    python3 tools/prd_check/prd_check.py coverage          # every FR and criterion owned once
    python3 tools/prd_check/prd_check.py drift FILE...     # quoted FR/AC text matches PRD v1.2
    python3 tools/prd_check/prd_check.py inventory         # each document quotes what it owns
    python3 tools/prd_check/prd_check.py index [--write]   # features index is up to date
"""

from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

from owners import (
    AC_OVERRIDE, ADDED_FEATURES, CROSS_CUTTING, CROSS_CUTTING_NAME, FR_OWNER_OVERRIDE, SLUG, STORY_OWNER,
)
from prd_parse import Prd, parse_prd

ROOT = Path(__file__).resolve().parents[2]
PRD_PATH = Path("docs/product/PRD.md")
INDEX_PATH = Path("docs/product/features/README.md")
PRIORITY_ORDER = ("Must", "Should", "Could")

QUOTE_PATTERNS = (
    ("FR", re.compile(r"\| (FR-\d\d) \| (.+?) \| (?:Resident|Operator|Guest|Both|All) \|\s*$")),
    ("FR", re.compile(r"- \*\*(FR-\d\d)\*\*: (.+)$")),
    ("AC", re.compile(r"\| (AC-\d\d\.\d+) \|\s*[HEX]\s*\| (.+?) \| (.+?) \| (.+?) \| [CX]-\d\d \|")),
    ("AC", re.compile(
        r"\d+\. \*\*(AC-\d\d\.\d+)\*\* — \*\*Given\*\* (.+?), \*\*When\*\* (.+?), \*\*Then\*\* (.+)$"
    )),
)


# A row that only points to another owner, e.g. "| AC-05.5 | X | — | — | (see C-04) | C-04 |".
CROSS_REFERENCE_ROW = re.compile(r"\(see [CX]-\d\d\) \| [CX]-\d\d \|\s*$")


def requirement_owners(prd: Prd) -> dict[str, list[str]]:
    owners: dict[str, list[str]] = {}
    for feature in prd.features.values():
        for fr in feature.requirements:
            owner = FR_OWNER_OVERRIDE.get(fr, feature.id)
            if owner not in owners.setdefault(fr, []):
                owners[fr].append(owner)
    return owners


def criterion_owner(prd: Prd) -> dict[str, str]:
    return {
        ac: AC_OVERRIDE.get(ac, STORY_OWNER.get(story.id, "?"))
        for story in prd.stories.values()
        for ac in story.criteria
    }


def coverage_problems(prd: Prd) -> list[str]:
    known = set(prd.features) | {CROSS_CUTTING}
    owners = requirement_owners(prd)
    problems = [f"{fr} has owners {o}" for fr, o in owners.items() if len(o) != 1]
    problems += [f"{fr} is in no feature" for fr in sorted(set(prd.requirements) - set(owners))]
    problems += [f"{fr} is not in Section 8" for fr in sorted(set(owners) - set(prd.requirements))]
    problems += [f"{us} has no owner" for us in sorted(set(prd.stories) - set(STORY_OWNER))]
    problems += [f"{ac} override is unknown" for ac in sorted(set(AC_OVERRIDE) - set(prd.criteria))]
    problems += [f"{ac} owner {o} is unknown" for ac, o in criterion_owner(prd).items() if o not in known]
    return problems


def _normalise(text: str) -> str:
    text = re.sub(r"<br>", " ", text)
    text = re.sub(r"[*`]", "", text)
    return re.sub(r"\s+", " ", text).strip(" .;,").lower()


def _expected(prd: Prd, kind: str, item: str) -> list[str] | None:
    if kind == "FR":
        found = prd.requirements.get(item)
        return [_normalise(found.text)] if found else None
    found = prd.criteria.get(item)
    return [_normalise(x) for x in (found.given, found.when, found.then)] if found else None


def drift(prd: Prd, paths: list[Path]) -> tuple[int, list[str]]:
    """Return the number of quoted FR/AC items checked and the mismatches found."""
    checked, mismatches = 0, []
    for path in paths:
        if not Path(path).is_file():
            mismatches.append(f"{path}: file not found")
            continue
        for number, line in enumerate(Path(path).read_text(encoding="utf-8").splitlines(), 1):
            if CROSS_REFERENCE_ROW.search(line):
                continue
            for kind, pattern in QUOTE_PATTERNS:
                match = pattern.match(line)
                if not match:
                    continue
                checked += 1
                item, quoted = match.group(1), [_normalise(g) for g in match.groups()[1:]]
                expected = _expected(prd, kind, item)
                if expected is None:
                    mismatches.append(f"{path}:{number}: {item} is not in PRD v1.2")
                elif quoted != expected:
                    mismatches.append(f"{path}:{number}: {item} differs from PRD v1.2")
                break
    return checked, mismatches


def _feature_paths(root: Path, feature: str) -> list[Path]:
    folder = f"{feature}-{SLUG[feature]}"
    return [root / "docs/product/features" / folder / "PRD.md", root / "specs" / folder / "spec.md"]


def present_features(prd: Prd, root: Path) -> list[str]:
    """Features with at least one of their two documents in this tree (inventory reports the other)."""
    return [f for f in [*prd.features, CROSS_CUTTING]
            if any(path.is_file() for path in _feature_paths(root, f))]


def inventory(prd: Prd, root: Path, only: list[str] | None = None) -> list[str]:
    """Report missing documents and owned FRs or criteria that a feature's documents do not quote."""
    fr_owner = {fr: o[0] for fr, o in requirement_owners(prd).items()}
    ac_owner = criterion_owner(prd)
    problems = []
    for feature in only or [*prd.features, CROSS_CUTTING]:
        owned = [fr for fr, o in fr_owner.items() if o == feature]
        owned += [ac for ac, o in ac_owner.items() if o == feature]
        for path in _feature_paths(root, feature):
            if not path.is_file():
                problems.append(f"{feature}: {path.relative_to(root)} is missing")
                continue
            quoted = set()
            for line in path.read_text(encoding="utf-8").splitlines():
                if CROSS_REFERENCE_ROW.search(line):
                    continue
                for _, pattern in QUOTE_PATTERNS:
                    match = pattern.match(line)
                    if match:
                        quoted.add(match.group(1))
                        break
            missing = [item for item in owned if item not in quoted]
            if missing:
                problems.append(f"{feature}: {path.relative_to(root)} does not quote {', '.join(missing)}")
    return problems


def _ranges(ids: list[str]) -> str:
    if not ids:
        return "—"

    def split(identifier: str) -> tuple[str, int]:
        head, number = re.match(r"(.*?)(\d+)$", identifier).groups()
        return head, int(number)

    runs: list[list[str]] = [[ids[0]]]
    for identifier in ids[1:]:
        head, number = split(identifier)
        last_head, last_number = split(runs[-1][-1])
        if head == last_head and number == last_number + 1:
            runs[-1].append(identifier)
        else:
            runs.append([identifier])
    parts = [r[0] if len(r) == 1 else f"{r[0]}, {r[1]}" if len(r) == 2 else f"{r[0]} to {r[-1]}"
             for r in runs]
    return ", ".join(parts)


def render_index(prd: Prd) -> str:
    owners = {fr: o[0] for fr, o in requirement_owners(prd).items()}
    ac_owner = criterion_owner(prd)
    order = [f.id for p in PRIORITY_ORDER for f in sorted(prd.features.values(), key=lambda f: f.id)
             if f.priority == p] + [CROSS_CUTTING]
    owned_fr = {c: sorted(fr for fr, o in owners.items() if o == c) for c in order}
    owned_ac = {c: sorted(ac for ac, o in ac_owner.items() if o == c) for c in order}
    lines = [
        "# Feature PRDs and specifications", "",
        "One readable feature PRD and one spec-kit specification for each feature of PRD v1.2, plus one",
        "cross-cutting document (decisions D-136 to D-139 and later entries in the decision register).", "",
        "## How the documents relate", "",
        "1. **PRD v1.2** (`docs/product/PRD.md`, submitted) and the **decision register** are the source of truth.",
        "2. The **specification** (`specs/<ID>-<slug>/spec.md`) governs implementation.",
        "3. The **feature PRD** (`docs/product/features/<ID>-<slug>/PRD.md`) is the readable companion and is",
        "   updated in the same change as its specification.",
        "4. Each functional requirement and acceptance criterion of PRD v1.2 is owned by exactly one",
        "   document (D-137); other documents reference it. FR-07 is owned by C-28 (D-138). Accessibility",
        "   (US-24) and the non-functional requirements belong to X-01 (D-139).",
        "5. Each feature is approved by Saeed, then opened as its own pull request and reviewed by Fdl.", "",
        "Requirements only: technical plans and tasks start after the technical-plan stage (backend:",
        "Firebase, ADR-0001; AI provider and libraries still open).", "",
        "## Checking", "",
        "`tools/prd_check/` checks this index and every feature document against PRD v1.2:", "",
        "```bash",
        "python3 tools/prd_check/prd_check.py coverage",
        "python3 tools/prd_check/prd_check.py drift docs/product/features/*/PRD.md specs/*/spec.md",
        "python3 tools/prd_check/prd_check.py inventory",
        "python3 tools/prd_check/prd_check.py index        # add --write to regenerate this file",
        "python3 -m unittest discover -s tools/prd_check",
        "```", "",
        "## Features", "",
        "| ID | Feature | Priority | Owned FRs | Owned ACs | Folder |", "|---|---|---|---|---|---|",
    ]
    for c in order:
        name = prd.features[c].name if c in prd.features else CROSS_CUTTING_NAME
        priority = prd.features[c].priority if c in prd.features else "Must (applies to all)"
        lines.append(f"| {c} | {name} | {priority} | {_ranges(owned_fr[c])} | {len(owned_ac[c])} "
                     f"| `{c}-{SLUG[c]}` |")
    lines += ["", f"Totals: {len(owners)} functional requirements and {len(ac_owner)} acceptance "
              "criteria, each owned once.", "",
              "## Features added after PRD v1.2", "",
              "New scope from D-144 to D-161, which stay PROPOSED until both team members agree. These",
              "features own no requirement of PRD v1.2; their documents have their own numbering.", "",
              "| ID | Feature | Priority | Folder |", "|---|---|---|---|"]
    lines += [f"| {c} | {name} | {priority} | `{c}-{slug}` |"
              for c, (name, priority, slug) in ADDED_FEATURES.items()]
    lines += ["",
              "## Acceptance-criterion ownership by user story", "",
              "| Story | Priority | Criteria and owner |", "|---|---|---|"]
    for story in prd.stories.values():
        groups: dict[str, list[str]] = {}
        for ac in story.criteria:
            groups.setdefault(ac_owner[ac], []).append(ac)
        cell = "; ".join(f"{_ranges(v)} → {k}" for k, v in groups.items())
        lines.append(f"| {story.id} {story.title} | {story.priority} | {cell} |")
    without = [c for c in order if c != CROSS_CUTTING and not owned_ac[c]]
    lines += ["", "## Known gaps carried from PRD v1.2", "",
              f"- Features with no acceptance criteria in PRD v1.2: {', '.join(without)}.",
              "  Their specifications need acceptance scenarios written and approved by the team before",
              "  they are planned; none are invented.",
              "- C-32 (Liquid Glass) is defined by NFR-U4 only and owns no functional requirement."]
    return "\n".join(lines) + "\n"


def main(argv: list[str]) -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawTextHelpFormatter)
    commands = parser.add_subparsers(dest="command", required=True)
    commands.add_parser("coverage")
    drift_cmd = commands.add_parser("drift")
    drift_cmd.add_argument("files", nargs="+", type=Path)
    commands.add_parser("inventory")
    index_cmd = commands.add_parser("index")
    index_cmd.add_argument("--write", action="store_true")
    args = parser.parse_args(argv)
    prd = parse_prd(ROOT / PRD_PATH)

    if args.command == "coverage":
        problems = coverage_problems(prd)
        print("\n".join(problems) or f"OK: {len(prd.requirements)} FRs and {len(prd.criteria)} "
              "acceptance criteria, each owned once")
        return 1 if problems else 0
    if args.command == "drift":
        checked, mismatches = drift(prd, args.files)
        print("\n".join(mismatches + [f"{checked} quoted items checked, {len(mismatches)} mismatches"]))
        return 1 if mismatches or not checked else 0
    if args.command == "inventory":
        problems = inventory(prd, ROOT)
        print("\n".join(problems) or "OK: every feature document quotes all the FRs and criteria it owns")
        return 1 if problems else 0
    expected, index = render_index(prd), ROOT / INDEX_PATH
    if args.write:
        index.write_text(expected, encoding="utf-8")
        print(f"written {INDEX_PATH}")
        return 0
    current = index.read_text(encoding="utf-8") if index.exists() else ""
    print("OK: index is up to date" if current == expected else
          f"{INDEX_PATH} is out of date; run with --write")
    return 0 if current == expected else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))

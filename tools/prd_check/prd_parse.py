"""Parse PRD v1.2 (docs/product/PRD.md) into features, requirements, stories and criteria."""

from __future__ import annotations

import re
from dataclasses import dataclass
from pathlib import Path

FR_ROW = re.compile(
    r"\| (FR-\d\d) \| (.+?) \| (?:Resident|Operator|Guest|Both|All) \| (Must|Should|Could) \|\s*$"
)
AC_ROW = re.compile(r"\| (AC-\d\d\.\d+) \|\s*([HEX])\s*\| (.+?) \| (.+?) \| (.+?) \|\s*$")
STORY_HEAD = re.compile(r"\*\*(US-\d\d)(?: \((Should|Could)\))? — (.+?)\*\* · (.+)")
FEATURE_ROW = re.compile(r"\| (C-\d\d) \| (.+)\|\s*$")


@dataclass(frozen=True)
class Feature:
    id: str
    name: str
    priority: str
    requirements: tuple[str, ...]


@dataclass(frozen=True)
class Requirement:
    id: str
    text: str
    priority: str


@dataclass(frozen=True)
class Criterion:
    id: str
    kind: str
    given: str
    when: str
    then: str


@dataclass(frozen=True)
class Story:
    id: str
    title: str
    priority: str
    criteria: tuple[str, ...]


@dataclass(frozen=True)
class Prd:
    features: dict[str, Feature]
    requirements: dict[str, Requirement]
    stories: dict[str, Story]
    criteria: dict[str, Criterion]


def expand_ids(text: str, prefix: str) -> tuple[str, ...]:
    """Expand 'FR-16 to FR-20, FR-09' into sorted, unique identifiers."""
    ids: set[str] = set()
    for first, last in re.findall(rf"{prefix}-(\d+)\s+to\s+{prefix}-(\d+)", text):
        ids.update(f"{prefix}-{n:02d}" for n in range(int(first), int(last) + 1))
    ids.update(f"{prefix}-{int(n):02d}" for n in re.findall(rf"{prefix}-(\d+)", text))
    return tuple(sorted(ids))


def _parse_features(lines: list[str]) -> dict[str, Feature]:
    features: dict[str, Feature] = {}
    in_scope_tables = False
    for line in lines:
        if line.startswith("### 7.2"):
            in_scope_tables = True
        elif line.startswith("### 7.4"):
            in_scope_tables = False
        if not in_scope_tables or not FEATURE_ROW.match(line):
            continue
        cells = [cell.strip() for cell in line.strip().strip("|").split("|")]
        priority = cells[2] if len(cells) == 4 else "Must"
        features[cells[0]] = Feature(cells[0], cells[1], priority, expand_ids(cells[-1], "FR"))
    return features


def _parse_stories(lines: list[str]) -> tuple[dict[str, Story], dict[str, Criterion]]:
    stories: dict[str, Story] = {}
    criteria: dict[str, Criterion] = {}
    heads: dict[str, tuple[str, str]] = {}
    owned: dict[str, list[str]] = {}
    current = None
    for line in lines:
        head = STORY_HEAD.match(line)
        if head:
            current = head.group(1)
            heads[current] = (head.group(3), head.group(2) or "Must")
            owned[current] = []
            continue
        row = AC_ROW.match(line)
        if row and current:
            criteria[row.group(1)] = Criterion(*row.group(1, 2, 3, 4, 5))
            owned[current].append(row.group(1))
    for story_id, (title, priority) in heads.items():
        stories[story_id] = Story(story_id, title, priority, tuple(owned[story_id]))
    return stories, criteria


def parse_prd(path: Path) -> Prd:
    lines = Path(path).read_text(encoding="utf-8").splitlines()
    requirements = {
        m.group(1): Requirement(m.group(1), m.group(2), m.group(3))
        for m in map(FR_ROW.match, lines)
        if m
    }
    stories, criteria = _parse_stories(lines)
    return Prd(_parse_features(lines), requirements, stories, criteria)

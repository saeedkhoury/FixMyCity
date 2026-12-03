"""Tests for prd_check. Run from the repository root:

    python3 -m unittest discover -s tools/prd_check
"""

import tempfile
import unittest
from pathlib import Path

import prd_check
from prd_parse import parse_prd

ROOT = Path(__file__).resolve().parents[2]
PRD = ROOT / "docs" / "product" / "PRD.md"


class ParseTest(unittest.TestCase):
    def test_parses_the_counts_of_prd_v1_2(self):
        prd = parse_prd(PRD)
        self.assertEqual(len(prd.features), 32)
        self.assertEqual(len(prd.requirements), 76)
        self.assertEqual(len(prd.stories), 30)
        self.assertEqual(sum(len(s.criteria) for s in prd.stories.values()), 168)


class CoverageTest(unittest.TestCase):
    def test_every_requirement_and_criterion_has_exactly_one_owner(self):
        problems = prd_check.coverage_problems(parse_prd(PRD))
        self.assertEqual(problems, [])


class DriftTest(unittest.TestCase):
    def _write(self, text):
        handle = tempfile.NamedTemporaryFile("w", suffix=".md", delete=False, encoding="utf-8")
        handle.write(text)
        handle.close()
        return Path(handle.name)

    def test_exact_quote_passes(self):
        prd = parse_prd(PRD)
        quote = f"- **FR-04**: {prd.requirements['FR-04'].text}\n"
        checked, mismatches = prd_check.drift(prd, [self._write(quote)])
        self.assertEqual((checked, mismatches), (1, []))

    def test_changed_requirement_is_reported(self):
        prd = parse_prd(PRD)
        changed = prd.requirements["FR-04"].text.replace("password", "passcode")
        checked, mismatches = prd_check.drift(prd, [self._write(f"- **FR-04**: {changed}\n")])
        self.assertEqual(checked, 1)
        self.assertEqual(len(mismatches), 1)

    def test_changed_acceptance_criterion_is_reported(self):
        line = (
            "1. **AC-03.2** — **Given** a user is on Reset Password, **When** the email address "
            "is not in a valid format, **Then** the request is accepted.\n"
        )
        checked, mismatches = prd_check.drift(parse_prd(PRD), [self._write(line)])
        self.assertEqual((checked, len(mismatches)), (1, 1))


class IndexTest(unittest.TestCase):
    def test_committed_index_is_up_to_date(self):
        expected = prd_check.render_index(parse_prd(PRD))
        actual = (ROOT / prd_check.INDEX_PATH).read_text(encoding="utf-8")
        self.assertEqual(actual, expected)


if __name__ == "__main__":
    unittest.main()

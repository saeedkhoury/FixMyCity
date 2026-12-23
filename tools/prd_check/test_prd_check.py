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


class DriftScopeTest(unittest.TestCase):
    _write = DriftTest._write

    def test_quote_containing_a_see_reference_is_still_checked(self):
        prd = parse_prd(PRD)
        changed = prd.requirements["FR-41"].text.replace("notification", "message", 1)
        checked, mismatches = prd_check.drift(prd, [self._write(f"- **FR-41**: {changed} (see C-10)\n")])
        self.assertEqual((checked, len(mismatches)), (1, 1))

    def test_cross_reference_rows_are_not_counted(self):
        row = "| AC-05.5 | X | — | — | (see C-04) | C-04 |\n"
        self.assertEqual(prd_check.drift(parse_prd(PRD), [self._write(row)]), (0, []))


class InventoryTest(unittest.TestCase):
    def test_documents_on_this_branch_quote_everything_they_own(self):
        # Feature documents live on their own branches until they are merged, so check the ones present.
        prd = parse_prd(PRD)
        present = prd_check.present_features(prd, ROOT)
        if not present:
            self.skipTest("no feature documents on this branch")
        self.assertEqual(prd_check.inventory(prd, ROOT, only=present), [])

    def _root_with(self, tmp, rel):
        target = Path(tmp) / rel
        target.parent.mkdir(parents=True)
        target.write_text("# placeholder\n", encoding="utf-8")
        return Path(tmp)

    def test_feature_with_only_a_prd_is_selected_and_its_spec_reported(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = self._root_with(tmp, "docs/product/features/C-11-push-notifications/PRD.md")
            prd = parse_prd(PRD)
            self.assertEqual(prd_check.present_features(prd, root), ["C-11"])
            problems = prd_check.inventory(prd, root, only=["C-11"])
            self.assertTrue(any("spec.md is missing" in p for p in problems))

    def test_feature_with_only_a_spec_is_selected_and_its_prd_reported(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = self._root_with(tmp, "specs/C-11-push-notifications/spec.md")
            prd = parse_prd(PRD)
            self.assertEqual(prd_check.present_features(prd, root), ["C-11"])
            problems = prd_check.inventory(prd, root, only=["C-11"])
            self.assertTrue(any("PRD.md is missing" in p for p in problems))

    def test_missing_owned_quote_is_reported(self):
        if not (ROOT / "specs/C-19-rejection-reason/spec.md").is_file():
            self.skipTest("C-19 documents are not on this branch")
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            for rel in ("docs/product/features/C-19-rejection-reason/PRD.md",
                        "specs/C-19-rejection-reason/spec.md"):
                target = root / rel
                target.parent.mkdir(parents=True)
                text = (ROOT / rel).read_text(encoding="utf-8")
                if rel.startswith("specs"):
                    text = "\n".join(l for l in text.splitlines() if not l.startswith("- **FR-48**"))
                target.write_text(text, encoding="utf-8")
            problems = prd_check.inventory(parse_prd(PRD), root, only=["C-19"])
            self.assertEqual(len(problems), 1)
            self.assertIn("FR-48", problems[0])

    def test_missing_feature_folder_is_reported(self):
        with tempfile.TemporaryDirectory() as tmp:
            problems = prd_check.inventory(parse_prd(PRD), Path(tmp), only=["C-11"])
            self.assertEqual(len(problems), 2)


class IndexTest(unittest.TestCase):
    def test_committed_index_is_up_to_date(self):
        expected = prd_check.render_index(parse_prd(PRD))
        actual = (ROOT / prd_check.INDEX_PATH).read_text(encoding="utf-8")
        self.assertEqual(actual, expected)

    def test_features_added_after_the_prd_are_listed_without_changing_the_totals(self):
        index = prd_check.render_index(parse_prd(PRD))
        for feature in ("C-33", "C-34", "C-35"):
            self.assertIn(f"| {feature} |", index)
        self.assertIn("76 functional requirements and 168 acceptance criteria", index)


if __name__ == "__main__":
    unittest.main()

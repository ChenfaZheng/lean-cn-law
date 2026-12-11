import hashlib
import json
import re
import sys
import unittest
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import verify
from corpus_checksums import article_directory_digest
from norm_sources import CorpusIndex, Position, Rejection


class CorpusChecksumsTests(unittest.TestCase):
    def setUp(self):
        tmp = TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = Path(tmp.name)
        directory = self.root / "corpus" / "demo"
        (directory / "attachments").mkdir(parents=True)
        self.first = directory / "第001条.md"
        self.second = directory / "第二条.md"
        self.attachment = directory / "attachments" / "notice.bin"
        self.first.write_bytes("# 第一条\n甲的记录。\n\n第二条规定应同时适用。\n".encode())
        self.second.write_bytes("# 第二条\n乙的说明。\n".encode())
        self.attachment.write_bytes(b"\xff\xfe\x00")
        # Insert the entries in reverse filename order to exercise canonical sorting.
        pins = {path.relative_to(directory).as_posix(): hashlib.sha256(path.read_bytes()).hexdigest()
                for path in (self.second, self.first, self.attachment)}
        self.current = {
            "id": "demo", "local_file": "corpus/demo", "format": "per_article_dir",
            "effective_date": "2026-01-01", "files_sha256": pins,
            "sha256": article_directory_digest(pins),
        }
        self.single_file = directory.parent / "single.md"
        self.single_file.write_bytes("第一条 单文件说明。\n".encode())
        self.single = {
            "id": "single", "local_file": "corpus/single.md", "effective_date": "2026-01-01",
            "sha256": hashlib.sha256(self.single_file.read_bytes()).hexdigest(),
        }
        self.old_file = directory.parent / "old.md"
        self.old_file.write_bytes("第一条 旧的说明。\n".encode())
        self.historical = {
            "id": "old", "local_file": "corpus/old.md", "effective_date": "2024-01-01",
            "sha256": hashlib.sha256(self.old_file.read_bytes()).hexdigest(),
        }
        (directory.parent / "edition_events.json").write_text("[]", encoding="utf-8")

    def write_manifest(self):
        manifest = {"corpora": [self.current, self.single], "historical_editions": [self.historical]}
        (self.root / "corpus" / "manifest.json").write_text(
            json.dumps(manifest, ensure_ascii=False), encoding="utf-8"
        )

    def check(self):
        self.write_manifest()
        # The synthetic corpus has no registered official editions.
        with (patch.object(verify, "ROOT", self.root),
              patch("corpus_sources.verify_official_corpus", return_value=0),
              patch("civil_sources.verify_civil_corpus")):
            verify.verify_corpus_checksums()

    def test_valid_directory_and_legacy_markdown(self):
        self.check()

    def test_reports_changed_file_even_when_parsed_text_is_identical(self):
        self.second.write_bytes(self.second.read_bytes().replace(b"\n", b"\r\n"))
        with self.assertRaisesRegex(RuntimeError, r"Checksum mismatch for corpus/demo/第二条\.md"):
            self.check()

    def test_reports_deleted_file(self):
        self.first.unlink()
        with self.assertRaisesRegex(RuntimeError, r"Missing corpus file: corpus/demo/第001条\.md"):
            self.check()

    def test_reports_added_article(self):
        (self.first.parent / "第三条.md").write_bytes("第三条 丙。\n".encode())
        with self.assertRaisesRegex(RuntimeError, r"Unexpected corpus file: corpus/demo/第三条\.md"):
            self.check()

    def test_reports_unregistered_readme_and_nested_attachment(self):
        (self.first.parent / "README.md").write_bytes(b"Supplementary information.\n")
        (self.attachment.parent / "extra.bin").write_bytes(b"more data")
        with self.assertRaises(RuntimeError) as error:
            self.check()
        self.assertEqual(str(error.exception).splitlines(), [
            "Unexpected corpus file: corpus/demo/README.md",
            "Unexpected corpus file: corpus/demo/attachments/extra.bin",
        ])

    def test_reports_changed_registered_attachment(self):
        self.attachment.write_bytes(b"changed")
        with self.assertRaisesRegex(RuntimeError, r"Checksum mismatch for corpus/demo/attachments/notice\.bin"):
            self.check()

    def test_rejects_directory_without_member_pins(self):
        del self.current["files_sha256"]
        with self.assertRaisesRegex(RuntimeError, r"corpus/demo: per_article_dir requires.*files_sha256"):
            self.check()

    def test_rejects_unrelated_edition_pin(self):
        self.current["sha256"] = "0" * 64
        with self.assertRaisesRegex(RuntimeError, r"Checksum mismatch for corpus/demo:"):
            self.check()

    def test_legacy_markdown_uses_whole_file_digest(self):
        for path in (self.single_file, self.old_file):
            with self.subTest(path=path.name):
                original = path.read_bytes()
                try:
                    path.write_bytes(original + b"\n")
                    with self.assertRaisesRegex(RuntimeError, f"Checksum mismatch for corpus/{re.escape(path.name)}:"):
                        self.check()
                finally:
                    path.write_bytes(original)

    def test_directory_fingerprint_is_sorted_compact_utf8_json(self):
        digest = hashlib.sha256(('{"第一条.md":"' + "1" * 64
                                 + '","第二条.md":"' + "2" * 64 + '"}').encode()).hexdigest()
        self.assertEqual(article_directory_digest({"第二条.md": "2" * 64, "第一条.md": "1" * 64}), digest)

    def test_norm_quote_checks_use_the_matching_article_file(self):
        self.write_manifest()
        index = CorpusIndex(self.root)
        position = Position("demo", self.current["sha256"], 2, 0, (1,))
        self.assertEqual(index.articles[("demo", 2, 0)].source_file, "corpus/demo/第二条.md")
        self.assertNotIn("corpus/demo/attachments/notice.bin", index.raw)
        index.check_quote(position, "乙的说明。", 20260101)
        reference = Position("demo", self.current["sha256"], 1, 0, (2,))
        index.check_quote(reference, "第二条规定应同时适用。", 20260101)
        with self.assertRaisesRegex(Rejection, "quote_mismatch"):
            index.check_quote(position, "甲的记录。", 20260101)

    def test_multiple_article_headings_in_one_file_are_rejected_after_pin_check(self):
        pins = self.current["files_sha256"]
        for heading in ("第二条", "# 第二条", "#第二条"):
            with self.subTest(heading=heading):
                data = f"第一条 甲的记录。\n{heading} 乙的说明。\n".encode()
                self.first.write_bytes(data)
                pins[self.first.name] = hashlib.sha256(data).hexdigest()
                self.current["sha256"] = article_directory_digest(pins)
                self.write_manifest()
                with self.assertRaisesRegex(ValueError, r"corpus/demo/第001条\.md:2: expected one article"):
                    CorpusIndex(self.root)


if __name__ == "__main__":
    unittest.main()

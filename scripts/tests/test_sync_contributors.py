#!/usr/bin/env python3
"""Unit tests for scripts/sync_contributors.py."""

from __future__ import annotations

import sys
import unittest
from pathlib import Path
from unittest.mock import patch

ROOT = Path(__file__).resolve().parent.parent.parent
sys.path.insert(0, str(ROOT / "scripts"))

import sync_contributors as sc  # noqa: E402


class SyncContributorsTests(unittest.TestCase):
    def test_discussion_and_inline_comment_authors_are_discovered(self) -> None:
        api = "https://api.github.com/repos/example/law"
        pages = {
            f"{api}/contributors?per_page=100": [{"login": "Committer"}],
            f"{api}/pulls?state=all&per_page=100": [{"user": {"login": "PrAuthor"}}],
            f"{api}/issues?state=all&per_page=100": [{"user": {"login": "IssueAuthor"}}],
            f"{api}/issues/comments?per_page=100": [
                {"user": {"login": "DiscussionReader"}, "body": "@mentions are not authors"},
                {"user": {"login": "Automation", "type": "Bot"}},
                {"user": None},
            ],
            f"{api}/pulls/comments?per_page=100": [
                {"user": {"login": "CodeReviewer"}},
                {"user": {"login": "discussionreader"}},
                {"user": {"login": "codex"}},
            ],
        }
        with patch.object(sc, "fetch_paginated_api", side_effect=lambda url, token: pages[url]):
            users = sc.fetch_all_github_users("example/law", None)
        people = sc.merge_and_sort_contributors(users, sc.DEFAULT_EXCLUDE)
        self.assertEqual([p["login"] for p in people], [
            "CodeReviewer", "Committer", "DiscussionReader", "IssueAuthor", "PrAuthor",
        ])

    def test_filters_bots_and_excluded_agents_and_sorts_case_insensitive(self) -> None:
        raw = [
            {"login": "Zhen1999", "id": 64884652, "type": "User", "avatar_url": "https://avatars.githubusercontent.com/u/64884652?v=4"},
            {"login": "codex", "id": 267193182, "type": "User", "avatar_url": "https://avatars.githubusercontent.com/u/267193182?v=4"},
            {"login": "dependabot[bot]", "id": 49699333, "type": "Bot", "avatar_url": "https://avatars.githubusercontent.com/u/49699333?v=4"},
            {"login": "YinkaiYu", "id": 104674783, "type": "User", "avatar_url": "https://avatars.githubusercontent.com/u/104674783?v=4"},
            {"login": "crazywoola", "id": 100913391, "type": "User", "avatar_url": "https://avatars.githubusercontent.com/u/100913391?v=4"},
            {"login": "yinkaiyu", "type": "User"},  # duplicate differing only by case
            None,
        ]
        result = sc.merge_and_sort_contributors(raw, sc.DEFAULT_EXCLUDE)
        self.assertEqual([c["login"] for c in result], ["crazywoola", "YinkaiYu", "Zhen1999"])
        self.assertEqual(result[1]["id"], 104674783)

    def test_wraps_rows_at_five_cells_per_row(self) -> None:
        contribs = [
            {
                "login": f"user{i}",
                "id": i,
                "avatar_url": f"https://avatars.githubusercontent.com/u/{i}?v=4",
                "html_url": f"https://github.com/user{i}",
            }
            for i in range(1, 8)
        ]
        table = sc.render_readme_table(contribs, cells_per_row=5)
        self.assertEqual(table.count("  <tr>"), 2)
        self.assertEqual(table.count("  </tr>"), 2)
        self.assertIn("<sub><b>@user1</b></sub>", table)
        self.assertIn("<sub><b>@user7</b></sub>", table)
        self.assertIn("&amp;s=96", table)

    def test_replace_marked_block_preserves_surrounding_blank_lines(self) -> None:
        src = (
            "Intro\n\n"
            "<!-- contributors:start -->\nold\n<!-- contributors:end -->\n\n"
            "- **License**: Apache 2.0\n"
        )
        out = sc.replace_marked_block(src, "<table>\n</table>")
        self.assertIn("</table>\n<!-- contributors:end -->\n\n- **License**", out)
        # Idempotent on second application
        self.assertEqual(sc.replace_marked_block(out, "<table>\n</table>"), out)

    def test_replace_marked_block_fails_closed_when_markers_missing(self) -> None:
        with self.assertRaises(ValueError):
            sc.replace_marked_block("No markers here\n", "<table></table>")

    def test_repo_files_pass_offline_check(self) -> None:
        self.assertEqual(sc.main(["--check"]), 0)


if __name__ == "__main__":
    unittest.main()

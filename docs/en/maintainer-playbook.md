# Maintainer playbook

Use this guide to triage contributions, review changes and release verified work. The [repository principles](../../AGENTS.md) govern all contributions. Build instructions live in the [developer guide](developer-guide.md).

## 1. PR Intake & Triage Rules

1. **Draft PR Policy**
   - Never merge, close, or silently take over a PR that is still marked `Draft`.
   - Leave concrete, actionable guidance in a single maintainer comment (e.g., splitting out illustrated public reports or eliminating global `maxRecDepth` overrides) and wait for the contributor to mark the PR `Ready for review`.
2. **Separate Dev PRs from Illustrated Public Reports**
   - Engineering and formalization PRs (`corpus/`, `CnLaw/`, `scripts/`, `docs/findings-for-public.md`, `docs/legal-mapping.md`, `docs/amendment-proposals.md`) must **not** bundle illustrated public reports (`site/public/`). Keep popular-science reports in dedicated PRs or issues so formal verification never stalls on editorial layout.
3. **Preserve Phase-1 Archive Purity**
   - For Stage II (v0.2) and later increments, all new sections in `docs/findings-for-public.md`, `docs/amendment-proposals.md`, and `docs/legal-mapping.md` (both ZH and `docs/en/`) **must go below `<!-- phase:v0.2 -->`**.
   - Confirm before merge that `site/research/phase-1.html` and `site/en/research/phase-1.html` remain free of unintended diffs against `main`.
4. **Stacked PR Merge Safety**
   - If another open PR (PR #B) targets the branch of an earlier PR (PR #A), **never pass `--delete-branch` when merging PR #A**.
   - Retarget PR #B to `main` (`gh pr edit <B> --base main`) before or immediately after merging PR #A, merge latest `main` into PR #B, and clean up superseded commits.
5. **External Fork PR CI Approval**
   - Pushes to external fork PR branches may pause GitHub Actions in `action_required`.
   - **Security rule**: Inspect the entire fork PR diff first (checking for workflow edits, malicious scripts, or unexpected changes) before approving via `gh api -X POST repos/YinkaiYu/lean-cn-law/actions/runs/<run_id>/approve`.

---

## 2. Independent review

For each substantive PR marked ready, assign one read-only reviewer who did not author the changes. An independent subagent can fill this role. Review the full diff against its base, cover the three questions below and give the author one set of findings with file or provision references. For an unaffected area, state why. After revisions, check the fixes and any new changes. Record the reviewed commit and `VERDICT: CONVERGED` in the PR when no substantive finding remains.

1. **Statutory Fidelity**
   - Verify verbatim quotations, effective dates, and partial repeals (`Status.repealed`) directly against `corpus/*.md`.
   - Check legal preconditions such as voting-class separation (e.g., excluding `v.secured = true` secured creditors from ordinary creditor voting groups), prior-paragraph conditions, and exception evaluation order.
   - Distinguish honestly among `legislativeDefect`, `interpretiveGap`, and `constructiveLeave`—never misclassify intentional legislative discretion as a defect.
2. **Formalization & Engineering**
   - Verify mathematical soundness, non-vacuity, defensive `Option` (`none`) characterizations, and universal boundary theorems (zero values, exact integer `fen` steps, exact rational `Frac` arithmetic).
   - Enforce pure kernel checks across all `.lean` files: zero `sorry`, `admit`, `native_decide`, custom `axiom`, or global `maxRecDepth` inflation (generated `SkeletonProofs.lean` scales via chunked `allRefsOk_append` lemmas); verify 1-to-1 coverage in `CnLaw/AxiomAudit.lean`.
   - Check fail-closed error handling, Python unit tests, UTF-8 no-BOM `lean-toolchain`, and strict **LF (`\n`)** line endings.
3. **Legislative Technique & Bilingual Site**
   - Verify symmetric ZH/EN parity across `docs/` and `docs/en/`, consistent numeric examples across Lean modules, `Main.lean`, docs, and HTML pages, clean heading hierarchy (`####` under `###`), zero broken internal/asset links, and a bilingual audit-log entry for reviews that change research conclusions.
   - Confirm `python scripts/build_site.py --check` passes cleanly.

---

### When to ask a human maintainer

If a choice changes project scope, the public classification of a finding, a stable interface or the release and publication plan, ask in the relevant issue or PR. State the decision in one sentence, give the viable options, recommend one and explain the consequence for contributors or readers. Continue independent work while the choice is open. Once answered, add the date, rationale, scope and discussion link to the [decision record](../decisions.md) and update the affected guide. Routine implementation choices follow existing decisions.

For a difficult design choice, look for a comparable implementation in [lean-us-law](https://github.com/lexifina/lean-us-law) or another project that solves the same problem. Link the specific file at a commit, explain the relevant difference in PRC law or data, and use a small example to test the idea. For exchange formats, start with the schema comparison in the [roadmap](ROADMAP.md).

## 3. Local Verification, Commit & Release Checklist

1. **No concurrent `lake build` in WSL**: Always run `python scripts/verify.py` sequentially to avoid Lake lock contention.
2. **Protect untracked local folders**: Run `git status -sb` before staging and **never use `git add -A` or `git add .`**; always pass explicit file paths (`git add -- <paths...>`) so local untracked folders (such as `xhs_promo/`) are never staged.
3. **LF line endings & GFM HTML-block blank line**:
   - Normalize edited files to LF (`\n`) and assert zero CRLF bytes before committing.
   - Always keep a blank line immediately after raw HTML blocks (`</table>` or `<!-- contributors:end -->`) in Markdown files so following Markdown lists render properly in GitHub Flavored Markdown.
4. **PowerShell Python tip**: Pipe single-quoted here-strings (`@' ... '@ | python -`) instead of multi-line double-quoted `python -c "..."` strings to avoid quote stripping.
5. **Standard local verification sequence**:
   ```sh
   python scripts/build_skeleton.py --check
   python scripts/build_site.py --check
   python scripts/sync_contributors.py --check
   python scripts/verify.py
   ```
6. **Post-merge production checks**: After pushing or merging to `main`, confirm all three workflows complete with `success`:
   - `Verify Lean 4 Formalization & Corpus Sync` (`.github/workflows/ci.yml`)
   - `Sync Contributors Wall` (`.github/workflows/contributors.yml`)
   - `Deploy Online Technical Report to GitHub Pages` (`.github/workflows/pages.yml`)

---

### Maintaining the status page

On a milestone delivery, public correction or research release, update [project status](STATUS.md) and its [Chinese edition](../STATUS.md). Pin a verified main commit and check counts against its corpus manifest, skeleton statistics and axiom audit. Link pending work to its issue or PR and mark accepted roadmap items complete. Track day-to-day ownership on GitHub and publish research conclusions with evidence in the relevant report.

## 4. Automated Contributor Wall & Scalable Tooling Governance

1. **Equal & Dynamic Contributor Wall**:
   - [`scripts/sync_contributors.py`](../../scripts/sync_contributors.py) aggregates commit authors, PR authors, and non-bot issue authors, filters bots and non-human agent handles listed in `exclude` inside [`site/assets/contributors.json`](../../site/assets/contributors.json), sorts uniformly by `@handle` (case-insensitive), and refreshes [`README.md`](../../README.md) and [`README_EN.md`](../../README_EN.md) with zero per-person contribution descriptions.
   - Content pages in `site/` load contributors dynamically via [`site/assets/app.js`](../../site/assets/app.js) from `site/assets/contributors.json`, eliminating manual edits across HTML files.
2. **Live Metrics & Issue Closure**:
   - Phase-2 research report counts in `scripts/build_site.py` are computed dynamically via `compute_repo_metrics()` from `reports/skeleton_audit.json` and `CnLaw/AxiomAudit.lean`. When adding new formal modules, update the module narrative, homepage card summary, and [`docs/en/audit-log.md`](audit-log.md).
   - Before closing an associated Issue, verify that all promised articles and theorems are landed on `main`, and post a concise thank-you summary in the Issue thread.

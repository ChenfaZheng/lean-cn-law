# Contributing to LEAN-CHINA-LAW

We warmly welcome legal scholars, lawmakers, judges, lawyers, tax and HR practitioners, engineers, and readers interested in public computational law to help build LEAN-CHINA-LAW.

---

## Option 1: Submit Leads and Doctrinal Reviews via GitHub

1. **Report a Suspected Legal Loophole or Calculation Conflict**
   - Open the [Legal Loophole / Conflict Lead Template](https://github.com/YinkaiYu/lean-cn-law/issues/new?template=legal-loophole.md) to submit a lead.
   - Describe in plain language: **relevant statutory text + concrete trigger scenario (specific salary, tenure, or family relationship) + practical impact + your suggested fix**.
   - If your example draws from a real case, please thoroughly anonymize all personal and confidential details (names, employers, case numbers, etc.).
2. **Conduct Adversarial "Statutory Fidelity" Reviews of Existing Findings**
   - Review [`docs/en/findings-for-public.md`](docs/en/findings-for-public.md) and [`docs/en/amendment-proposals.md`](docs/en/amendment-proposals.md) (or the Chinese originals under [`docs/`](docs/)).
   - Use the [Statutory Check & Doctrinal Review Template](https://github.com/YinkaiYu/lean-cn-law/issues/new?template=legal-review.md) to point out issues already addressed by newer judicial interpretations, areas of intentional legislative discretion, or refinements needed for alignment with PRC legislative drafting specifications.
3. **Nominate the Next PRC Statutes for Formal Verification**
   - Use the [New Statute Proposal Template](https://github.com/YinkaiYu/lean-cn-law/issues/new?template=new-statute.md) to suggest high-impact statutes or regulations with intricate calculations or priority rules (such as the *Company Law*, *Enterprise Bankruptcy Law*, *Social Insurance Law*, or *Criminal Law* General Provisions).

---

## Option 2: Contribute with an AI Assistant

Replace the bracketed placeholder below with your idea and send it directly to your AI assistant (such as Qwen Office, Workbuddy, Doubao, DeepSeek Harness, Claude Code, or Cursor):

```text
Please help me contribute to https://github.com/YinkaiYu/lean-cn-law: [describe the PRC statute, loophole lead, or review fix you want to add]. Please clone the repository, read AGENTS.md first, follow its workflow and verification checks, and prepare a pull request (PR).
```

---

## Option 3: Repository Conventions & Verification Rules

Repository layout, statutory text proofreading standards, formal verification rules, and automated CI checks are maintained in [`AGENTS.md`](AGENTS.md) and [`.github/PULL_REQUEST_TEMPLATE.md`](.github/PULL_REQUEST_TEMPLATE.md) for maintainers and AI coding assistants.

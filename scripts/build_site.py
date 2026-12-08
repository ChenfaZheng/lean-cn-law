#!/usr/bin/env python3
"""Render human-facing Markdown documents into cohesive serif HTML pages under site/docs/.

Developer-only guides (such as AGENTS.md and docs/architecture.md) are intentionally
excluded from the public reader portal.
"""

from __future__ import annotations

import argparse
import html
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SITE_DIR = ROOT / "site"
DOCS_OUT_DIR = SITE_DIR / "docs"
GITHUB_BLOB = "https://github.com/YinkaiYu/lean-cn-law/blob/main"

DOC_SPECS = [
    {
        "src": ROOT / "docs" / "findings-for-public.md",
        "out": DOCS_OUT_DIR / "findings.html",
        "nav": "docs",
        "page_title": "中国现行法律形式化验证白皮书",
        "description": "第一期 6 部法规与司法解释共 284 条的结构体检与 11 项经 Lean 4 证明的重点发现。",
    },
    {
        "src": ROOT / "docs" / "amendment-proposals.md",
        "out": DOCS_OUT_DIR / "amendments.html",
        "nav": "docs",
        "page_title": "修法与司法解释建议草案对照表",
        "description": "面向立法与司法研究机关的现行条文对照、建议修改草案、政策权衡与 Lean 4 补丁单调性验证。",
    },
    {
        "src": ROOT / "docs" / "legal-mapping.md",
        "out": DOCS_OUT_DIR / "legal-mapping.html",
        "nav": "docs",
        "page_title": "法条与形式化声明映射索引",
        "description": "中国现行法律条款项与 Lean 4 骨架模块、语义函数及核心证明定理的双向检索索引。",
    },
    {
        "src": ROOT / "docs" / "audit-log.md",
        "out": DOCS_OUT_DIR / "audit-log.html",
        "nav": "docs",
        "page_title": "独立交叉核验与收敛记录",
        "description": "围绕法条原文忠实度、数学工程严谨性与立法技术规范开展的四轮独立交叉核验记录。",
    },
    {
        "src": ROOT / "docs" / "ROADMAP.md",
        "out": DOCS_OUT_DIR / "roadmap.html",
        "nav": "roadmap",
        "page_title": "中国法律体系全量形式化演进路线图",
        "description": "从三部民生法第一期试点扩展至《民法典》全编、公司法、破产法与刑法总则的长期规划。",
    },
    {
        "src": ROOT / "CONTRIBUTING.md",
        "out": DOCS_OUT_DIR / "contributing.html",
        "nav": "contributing",
        "page_title": "参与共建与线索提交指南",
        "description": "向 lean-cn-law 提交法条漏洞线索、法学复核意见或借助 AI 助手参与补充的说明。",
    },
]

LOCAL_DOC_MAP = {
    "findings-for-public.md": "findings.html",
    "docs/findings-for-public.md": "findings.html",
    "amendment-proposals.md": "amendments.html",
    "docs/amendment-proposals.md": "amendments.html",
    "legal-mapping.md": "legal-mapping.html",
    "docs/legal-mapping.md": "legal-mapping.html",
    "audit-log.md": "audit-log.html",
    "docs/audit-log.md": "audit-log.html",
    "ROADMAP.md": "roadmap.html",
    "docs/ROADMAP.md": "roadmap.html",
    "CONTRIBUTING.md": "contributing.html",
}

BRAND_SVG = """<svg class="brand-mark" viewBox="0 0 36 36" aria-hidden="true">
  <line class="scale-axis" x1="18" y1="6.5" x2="18" y2="29.5" stroke-width="2" stroke-linecap="round"/>
  <line class="scale-axis" x1="13" y1="29.5" x2="23" y2="29.5" stroke-width="2" stroke-linecap="round"/>
  <g class="scale-beam">
    <line class="beam-bar" x1="6.5" y1="14.5" x2="29.5" y2="14.5" stroke-width="2" stroke-linecap="round"/>
    <circle class="node-pneuma" cx="6.5" cy="14.5" r="2.7" stroke-width="1.8"/>
    <circle class="node-ousia" cx="29.5" cy="14.5" r="2.7"/>
  </g>
  <polygon class="fulcrum-diamond" points="18,10.8 21.7,14.5 18,18.2 14.3,14.5"/>
</svg>"""

EPIGRAPH_CREST = """<svg class="epigraph-crest" viewBox="0 0 24 24" aria-hidden="true">
  <path d="M12 2 L14.8 9.2 L22 12 L14.8 14.8 L12 22 L9.2 14.8 L2 12 L9.2 9.2 Z" fill="none" stroke="currentColor" stroke-width="1.4"/>
  <circle cx="12" cy="12" r="2.2" fill="currentColor"/>
</svg>"""


def rewrite_href(href: str, src_path: Path) -> str:
    if href.startswith(("http://", "https://", "#", "mailto:")):
        return href
    clean = href.split("#")[0]
    frag = "#" + href.split("#", 1)[1] if "#" in href else ""
    if clean in LOCAL_DOC_MAP:
        return LOCAL_DOC_MAP[clean] + frag
    # Resolve relative to source markdown file and map repo files to GitHub blob
    resolved = (src_path.parent / clean).resolve()
    try:
        rel = resolved.relative_to(ROOT).as_posix()
        if rel in LOCAL_DOC_MAP:
            return LOCAL_DOC_MAP[rel] + frag
        return f"{GITHUB_BLOB}/{rel}{frag}"
    except ValueError:
        return href


def render_inline(text: str, src_path: Path) -> str:
    # Protect inline code spans first
    code_tokens: list[str] = []

    def stash_code(m: re.Match[str]) -> str:
        code_tokens.append(f"<code>{html.escape(m.group(1))}</code>")
        return f"\x00CODE{len(code_tokens) - 1}\x00"

    text = re.sub(r"`([^`]+)`", stash_code, text)

    # Protect intentional <br> tags from table cells
    text = text.replace("<br>", "\x00BR\x00").replace("<br/>", "\x00BR\x00")

    # Strip ornamental emoji prefixes for cohesive serif editorial typography
    text = text.replace("💡 ", "").replace("✅ ", "")

    # Escape HTML
    text = html.escape(text, quote=False)

    # Links: [label](href)
    def repl_link(m: re.Match[str]) -> str:
        label = m.group(1)
        href = rewrite_href(m.group(2), src_path)
        ext = ' target="_blank" rel="noopener"' if href.startswith("http") else ""
        return f'<a href="{html.escape(href, quote=True)}"{ext}>{label}</a>'

    text = re.sub(r"\[([^\]]+)\]\(([^)]+)\)", repl_link, text)

    # Bold & Italic
    text = re.sub(r"\*\*([^*]+)\*\*", r"<strong>\1</strong>", text)
    text = re.sub(r"(?<!\*)\*([^*]+)\*(?!\*)", r"<em>\1</em>", text)

    # Restore <br> and code spans
    text = text.replace("\x00BR\x00", "<br>")
    for idx, tok in enumerate(code_tokens):
        text = text.replace(f"\x00CODE{idx}\x00", tok)

    return text


def split_table_row(line: str) -> list[str]:
    stripped = line.strip()
    if stripped.startswith("|"):
        stripped = stripped[1:]
    if stripped.endswith("|"):
        stripped = stripped[:-1]
    return [cell.strip() for cell in stripped.split("|")]


def is_table_sep(line: str) -> bool:
    cells = split_table_row(line)
    return bool(cells) and all(re.fullmatch(r":?-{3,}:?", c) for c in cells)


def parse_alignments(sep_line: str) -> list[str]:
    aligns: list[str] = []
    for cell in split_table_row(sep_line):
        if cell.startswith(":") and cell.endswith(":"):
            aligns.append("center")
        elif cell.endswith(":"):
            aligns.append("num")
        else:
            aligns.append("")
    return aligns


def markdown_to_html(md: str, src_path: Path) -> tuple[str, str, list[tuple[str, str]]]:
    """Return (h1_title, body_html, toc_items[(id, title)])."""
    lines = md.splitlines()
    i = 0
    h1_title = ""
    toc: list[tuple[str, str]] = []
    out: list[str] = []
    sec_idx = 0

    while i < len(lines):
        line = lines[i]
        stripped = line.strip()

        if not stripped:
            i += 1
            continue

        # Horizontal rule
        if re.fullmatch(r"-{3,}", stripped):
            out.append("<hr>")
            i += 1
            continue

        # Fenced code block
        if stripped.startswith("```"):
            i += 1
            code_lines: list[str] = []
            while i < len(lines) and not lines[i].strip().startswith("```"):
                code_lines.append(lines[i])
                i += 1
            if i < len(lines):
                i += 1
            out.append(f"<pre><code>{html.escape(chr(10).join(code_lines))}</code></pre>")
            continue

        # Headings
        hm = re.match(r"^(#{1,4})\s+(.+)$", stripped)
        if hm:
            level = len(hm.group(1))
            raw_title = hm.group(2).strip()
            if level == 1 and not h1_title:
                h1_title = raw_title
                i += 1
                continue
            rendered = render_inline(raw_title, src_path)
            if level == 2:
                sec_idx += 1
                sec_id = f"sec-{sec_idx}"
                plain = html.unescape(re.sub(r"<[^>]+>", "", rendered))
                toc.append((sec_id, plain))
                out.append(f'<h2 id="{sec_id}">{rendered}</h2>')
            else:
                out.append(f"<h{level}>{rendered}</h{level}>")
            i += 1
            continue

        # Blockquote
        if stripped.startswith(">"):
            bq_lines: list[str] = []
            while i < len(lines) and lines[i].strip().startswith(">"):
                content = lines[i].strip()[1:].lstrip()
                bq_lines.append(content)
                i += 1
            # Group into paragraphs separated by blank quote lines
            paras: list[str] = []
            buf: list[str] = []
            for bl in bq_lines:
                if not bl:
                    if buf:
                        paras.append("<br>".join(render_inline(x, src_path) for x in buf))
                        buf = []
                else:
                    buf.append(bl)
            if buf:
                paras.append("<br>".join(render_inline(x, src_path) for x in buf))
            inner = "".join(f"<p>{p}</p>" for p in paras)
            out.append(f"<blockquote>{inner}</blockquote>")
            continue

        # GFM Table
        if "|" in stripped and i + 1 < len(lines) and is_table_sep(lines[i + 1]):
            headers = split_table_row(line)
            aligns = parse_alignments(lines[i + 1])
            i += 2
            rows: list[list[str]] = []
            while i < len(lines) and lines[i].strip().startswith("|"):
                rows.append(split_table_row(lines[i]))
                i += 1
            thead = "".join(
                f'<th{f" class=\"{aligns[idx]}\"" if idx < len(aligns) and aligns[idx] == "num" else ""}>'
                f"{render_inline(cell, src_path)}</th>"
                for idx, cell in enumerate(headers)
            )
            tbody_rows: list[str] = []
            for row in rows:
                tds = "".join(
                    f'<td{f" class=\"{aligns[idx]}\"" if idx < len(aligns) and aligns[idx] == "num" else ""}>'
                    f"{render_inline(cell, src_path)}</td>"
                    for idx, cell in enumerate(row)
                )
                tbody_rows.append(f"<tr>{tds}</tr>")
            out.append(
                '<div class="table-scroll"><table>'
                f"<thead><tr>{thead}</tr></thead>"
                f'<tbody>{"".join(tbody_rows)}</tbody>'
                "</table></div>"
            )
            continue

        # Lists (unordered / ordered, with nested sub-items & indented quotes)
        if re.match(r"^(\s*)([-*]|\d+\.)\s+", line):
            list_html, i = parse_list(lines, i, src_path)
            out.append(list_html)
            continue

        # Paragraph
        para_lines: list[str] = []
        while i < len(lines):
            cur = lines[i]
            s = cur.strip()
            if (
                not s
                or re.fullmatch(r"-{3,}", s)
                or s.startswith(("```", "#", ">"))
                or re.match(r"^(\s*)([-*]|\d+\.)\s+", cur)
                or ("|" in s and i + 1 < len(lines) and is_table_sep(lines[i + 1]))
            ):
                break
            para_lines.append(s)
            i += 1
        joined = "<br>".join(render_inline(x, src_path) for x in para_lines)
        out.append(f"<p>{joined}</p>")

    return h1_title, "\n".join(out), toc


def parse_list(lines: list[str], start: int, src_path: Path) -> tuple[str, int]:
    first_m = re.match(r"^(\s*)([-*]|\d+\.)\s+(.*)$", lines[start])
    assert first_m is not None
    base_indent = len(first_m.group(1))
    ordered = first_m.group(2).endswith(".")
    tag = "ol" if ordered else "ul"
    items: list[str] = []
    i = start

    while i < len(lines):
        line = lines[i]
        if not line.strip():
            break
        m = re.match(r"^(\s*)([-*]|\d+\.)\s+(.*)$", line)
        if not m or len(m.group(1)) < base_indent:
            break
        if len(m.group(1)) > base_indent:
            # Nested list attached to previous item
            sub_html, i = parse_list(lines, i, src_path)
            if items:
                items[-1] = items[-1][:-5] + sub_html + "</li>"
            continue
        cur_ordered = m.group(2).endswith(".")
        if cur_ordered != ordered:
            break

        item_text = m.group(3).strip()
        # Clean task-list checkboxes cleanly into readable glyphs
        if item_text.startswith("[x] ") or item_text.startswith("[X] "):
            item_text = "已完成：" + item_text[4:]
        elif item_text.startswith("[ ] "):
            item_text = "规划中：" + item_text[4:]

        parts = [render_inline(item_text, src_path)]
        i += 1

        # Absorb indented continuation lines / nested quotes / nested lists
        while i < len(lines):
            nxt = lines[i]
            if not nxt.strip():
                # Peek ahead: if next non-empty line is indented more than base, keep going
                j = i + 1
                while j < len(lines) and not lines[j].strip():
                    j += 1
                if j < len(lines) and (len(lines[j]) - len(lines[j].lstrip())) > base_indent:
                    i += 1
                    continue
                break
            nxt_indent = len(nxt) - len(nxt.lstrip())
            if nxt_indent <= base_indent:
                break
            if re.match(r"^(\s*)([-*]|\d+\.)\s+", nxt):
                sub_html, i = parse_list(lines, i, src_path)
                parts.append(sub_html)
            elif nxt.strip().startswith(">"):
                q_text = nxt.strip()[1:].lstrip()
                parts.append(f"<blockquote><p>{render_inline(q_text, src_path)}</p></blockquote>")
                i += 1
            else:
                parts.append("<br>" + render_inline(nxt.strip(), src_path))
                i += 1

        items.append("<li>" + "".join(parts) + "</li>")

    return f"<{tag}>" + "".join(items) + f"</{tag}>", i


def render_doc_page(spec: dict) -> str:
    src: Path = spec["src"]
    md = src.read_text(encoding="utf-8")
    h1_raw, body_html, toc = markdown_to_html(md, src)
    h1_display = spec["page_title"] or h1_raw
    nav_key = spec["nav"]

    toc_items = "\n".join(
        f'          <li><a href="#{sec_id}">{html.escape(label)}</a></li>'
        for sec_id, label in toc
    )

    def nav_attr(key: str) -> str:
        return ' aria-current="page"' if nav_key == key else ""

    return f"""<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>{html.escape(h1_display)} — 法衡 lean-cn-law</title>
  <meta name="description" content="{html.escape(spec['description'], quote=True)}">
  <link rel="icon" href="../assets/logo.svg" type="image/svg+xml">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@500;600;700&family=Noto+Serif+SC:wght@400;500;600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="../assets/style.css">
</head>
<body>
  <div class="progress-bar" id="progressBar"></div>

  <header class="site-header">
    <div class="header-inner">
      <a class="brand-link" href="../index.html" aria-label="返回法衡门户首页">
        {BRAND_SVG}
        <span class="brand-wordmark">
          <span class="brand-cn">法衡</span>
          <span class="brand-en">lean-cn-law</span>
        </span>
      </a>
      <nav class="header-nav" aria-label="主导航">
        <a href="../index.html">门户</a>
        <a href="../reports/phase-1.html">专题报告</a>
        <a href="findings.html"{nav_attr('docs')}>研究文档</a>
        <a href="roadmap.html"{nav_attr('roadmap')}>演进路线</a>
        <a href="contributing.html"{nav_attr('contributing')}>参与共建</a>
        <button class="theme-toggle" id="themeToggle" type="button" aria-label="切换阅读主题">
          <span class="arkhe-dot"></span>
          <span class="arkhe-label">芒</span>
        </button>
      </nav>
    </div>
  </header>

  <main class="article-shell">
    <aside class="article-toc" aria-label="文档目录">
      <a class="toc-back" href="../index.html">← 返回门户首页</a>
      <div class="toc-heading">目录</div>
      <ul class="toc-list">
{toc_items}
      </ul>
    </aside>

    <article class="article-body">
      <header class="article-header">
        <h1>{html.escape(h1_display)}</h1>
        <p class="article-lead">{html.escape(spec['description'])}</p>
      </header>
      {body_html}
    </article>
  </main>

  <footer class="site-footer">
    <div class="footer-inner">
      <div>
        <p>本项目全部内容仅用于立法技术研究、法学教育交流与公共讨论，不构成任何具体案件的正式法律意见、税务筹划建议或司法裁判依据。</p>
        <button class="epigraph-trigger" id="epigraphTrigger" data-root="../" type="button" title="点击切换题记与彩蛋">
          {EPIGRAPH_CREST}
          <span class="epigraph-text">水之流转，法之衡平。</span>
        </button>
      </div>
      <div class="footer-links">
        <a href="../index.html">门户首页</a>
        <a href="../reports/phase-1.html">第一期专题报告</a>
        <a href="amendments.html">修法建议草案</a>
        <a href="https://github.com/YinkaiYu/lean-cn-law" target="_blank" rel="noopener">GitHub 仓库</a>
      </div>
    </div>
  </footer>

  <script src="../assets/app.js"></script>
</body>
</html>
"""


def main() -> int:
    parser = argparse.ArgumentParser(description="Build online HTML doc pages under site/docs/")
    parser.add_argument("--check", action="store_true", help="Verify generated HTML files are up to date")
    args = parser.parse_args()

    DOCS_OUT_DIR.mkdir(parents=True, exist_ok=True)
    mismatches: list[str] = []

    for spec in DOC_SPECS:
        rendered = render_doc_page(spec)
        out_path: Path = spec["out"]
        if args.check:
            if not out_path.exists() or out_path.read_text(encoding="utf-8") != rendered:
                mismatches.append(str(out_path.relative_to(ROOT)))
        else:
            out_path.write_text(rendered, encoding="utf-8", newline="\n")
            print(f"Wrote {out_path.relative_to(ROOT)}")

    if args.check:
        if mismatches:
            print("Out-of-date site doc pages:", ", ".join(mismatches), file=sys.stderr)
            return 1
        print(f"Site doc sync check passed ({len(DOC_SPECS)} online doc pages up to date).")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

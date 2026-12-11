"""Generate only dated-window fixtures justified by explicit partial-repeal metadata."""
from datetime import date
import json


def day_key(value):
    parsed = date.fromisoformat(value)
    if parsed.isoformat() != value:
        raise ValueError(f"Expected canonical date, got {value!r}")
    return int(value.replace("-", ""))


def recorded_windows(corpora, statutes, repeal_rows, historical_refs):
    by_id = {c["id"]: c for c in corpora}
    if len(by_id) != len(corpora):
        raise ValueError("Duplicate corpus id")
    endpoints = {}
    events = []

    def norm(law, art, para):
        base, suffix = (art.base, art.suffix) if hasattr(art, "base") else (art, 0)
        return (law, base, suffix, para)

    def put(t, start, end=None):
        row = (start, end)
        if t in endpoints and endpoints[t] != row:
            raise ValueError(f"Inconsistent recorded windows at {t}")
        endpoints[t] = row

    cutoffs = {}
    for row in repeal_rows:
        k = norm(row["law_id"], row["article"], row["paragraph"])
        if k in cutoffs:
            raise ValueError(f"Duplicate repeal endpoint {k}")
        cutoffs[k] = day_key(row["effective_date"])

    for row in repeal_rows:
        law, a, p = row["law_id"], row["article"], row["paragraph"]
        target_key = norm(law, a, p)
        change = cutoffs[target_key]
        authority, aa = row["authority_id"], row["authority_article"]
        first = day_key(by_id[law]["effective_date"])
        authority_first = day_key(by_id[authority]["effective_date"])
        if not first < change or authority_first > change:
            raise ValueError(f"Invalid commencement/repeal timeline for {row}")
        parsed_target = {para.para_no for para in statutes[law][a].paragraphs}
        if p not in parsed_target:
            raise ValueError(f"Missing target paragraph for {row}")
        for para in statutes[law][a].paragraphs:
            ep = norm(law, a, para.para_no)
            put(ep, first, cutoffs.get(ep))
        # Unlike a current citation, authority may point to an endpoint ending on its start.
        authority_art_key = norm(authority, aa, 0)[:3]
        edges = [r for r in historical_refs
                 if norm(r.target_law_id, r.target_article, r.target_para) == target_key
                 and norm(r.source_law_id, r.source_article, 0)[:3] == authority_art_key]
        candidates = {r.source_para for r in edges}
        parsed_authority = {para.para_no for para in statutes[authority][aa].paragraphs}
        if not candidates <= parsed_authority:
            raise ValueError(f"Missing authority paragraph for {row}")
        # The manifest pins the authority article even if the reference parser
        # cannot uniquely refine its paragraph. 0 denotes the article root.
        source_para = next(iter(candidates)) if len(candidates) == 1 else 0
        ep = norm(authority, aa, source_para)
        put(ep, authority_first, cutoffs.get(ep))
        events.append((ep, target_key, change))

    return endpoints, events


def render_dated_references(corpora, statutes, repeal_rows, historical_refs):
    endpoints, events = recorded_windows(corpora, statutes, repeal_rows, historical_refs)

    def key(law, base, suffix, para):
        return f'⟨{json.dumps(law, ensure_ascii=False)}, {base}, {suffix}, {para}⟩'

    lines = ["import CnLaw.Kernel.DatedReference",
             "", "-- Auto-generated from explicit corpus repeal and resolved authority records.",
             "namespace CnLaw.DatedReference.Generated", "def windows : List Window := ["]
    for t,(start,end) in sorted(endpoints.items()):
        stop = "none" if end is None else f"some {end}"
        lines.append(f"  ⟨{key(*t)}, {start}, {stop}⟩,")
    lines += ["]", "", "def events : List RepealEvent := ["]
    for source,target,d in sorted(events):
        lines.append(f"  ⟨{key(*source)}, {key(*target)}, {d}⟩,")
    lines += ["]", "", "end CnLaw.DatedReference.Generated", ""]
    return "\n".join(lines)

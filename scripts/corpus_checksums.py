"""Verify manifest SHA-256 pins against the complete bytes of local corpus files."""

import hashlib
import json
import re
from pathlib import Path, PurePosixPath

from parsers import china_law_article_paths


def article_directory_digest(member_digests: dict[str, str]) -> str:
    """Hash the compact, sorted UTF-8 JSON object of relative paths and SHA-256 pins."""
    payload = json.dumps(member_digests, ensure_ascii=False, sort_keys=True, separators=(",", ":"))
    return hashlib.sha256(payload.encode("utf-8")).hexdigest()


def _require_digest(relative_path: str, expected: str, actual: str) -> None:
    if actual != expected:
        raise ValueError(f"Checksum mismatch for {relative_path}: expected {expected}, got {actual}")


def read_verified_corpus(root: Path, entry: dict) -> dict[str, bytes]:
    """Verify every pinned file and return only the source bytes used by the parser."""
    relative_path = entry["local_file"]
    path = root / relative_path
    expected = entry.get("sha256", "")
    if entry.get("format") != "per_article_dir":
        if not path.is_file():
            raise ValueError(f"Missing corpus file: {relative_path}")
        data = path.read_bytes()
        _require_digest(relative_path, expected, hashlib.sha256(data).hexdigest())
        return {relative_path: data}

    if not path.is_dir():
        raise ValueError(f"Missing corpus directory: {relative_path}")
    pins = entry.get("files_sha256")
    if not isinstance(pins, dict) or not pins:
        raise ValueError(f"{relative_path}: per_article_dir requires a nonempty files_sha256 map")
    for name, digest in pins.items():
        relative = PurePosixPath(name)
        if (not relative.parts or relative.is_absolute() or ".." in relative.parts
                or relative.as_posix() != name or "\\" in name):
            raise ValueError(f"{relative_path}: invalid relative path in files_sha256: {name!r}")
        if not isinstance(digest, str) or re.fullmatch(r"[0-9a-f]{64}", digest) is None:
            raise ValueError(f"{relative_path}/{name}: expected a lowercase SHA-256 digest")

    members = {
        member.relative_to(path).as_posix(): member
        for member in path.rglob("*") if member.is_file()
    }
    missing = pins.keys() - members.keys()
    added = members.keys() - pins.keys()
    if missing or added:
        issues = [f"Missing corpus file: {relative_path}/{name}" for name in sorted(missing)]
        issues += [f"Unexpected corpus file: {relative_path}/{name}" for name in sorted(added)]
        raise ValueError("\n".join(issues))

    article_paths = set(china_law_article_paths(path))
    if not article_paths:
        raise ValueError(f"No article Markdown files in corpus directory: {relative_path}")
    verified = {}
    for name in sorted(members):
        member = members[name]
        source = member.relative_to(root).as_posix()
        data = member.read_bytes()
        _require_digest(source, pins[name], hashlib.sha256(data).hexdigest())
        if member in article_paths:
            verified[source] = data
    _require_digest(relative_path, expected, article_directory_digest(pins))
    return verified

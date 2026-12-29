#!/usr/bin/env python3
"""Zero-dependency offline verifier for QEDCheck OpenAlex Audit Records.

Usage:
    python verify_records.py
"""
from __future__ import annotations

import hashlib
import json
from pathlib import Path
import sys


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as fh:
        for chunk in iter(lambda: fh.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def verify_signature(root: Path, manifest_bytes: bytes) -> str:
    sig_doc = json.loads((root / "MASTER_MANIFEST.sig.json").read_text(encoding="utf-8"))
    pub_doc = json.loads((root / "root_public_key.json").read_text(encoding="utf-8"))
    if sig_doc["manifest_sha256"] != hashlib.sha256(manifest_bytes).hexdigest():
        raise ValueError("SIGNATURE_MANIFEST_SHA256_MISMATCH")
    if sig_doc["public_key_hex"] != pub_doc["public_key_hex"]:
        raise ValueError("PUBLIC_KEY_MISMATCH")
    try:
        from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PublicKey
    except ImportError:
        return "SKIPPED_NO_CRYPTOGRAPHY"
    pub = Ed25519PublicKey.from_public_bytes(bytes.fromhex(pub_doc["public_key_hex"]))
    pub.verify(bytes.fromhex(sig_doc["signature_hex"]), manifest_bytes)
    return f"VERIFIED ({pub_doc['key_id']}, sha256={pub_doc['public_key_sha256'][:16]}...)"


def replay_z3(root: Path) -> tuple[int, str]:
    try:
        import z3
    except ImportError:
        return 0, "SKIPPED_NO_Z3"
    idx = json.loads((root / "INDEX.json").read_text(encoding="utf-8"))
    checked = 0
    for rec_entry in idx["records"]:
        pdir = root / "papers" / rec_entry["folder"]
        rec = json.loads((pdir / "record.json").read_text(encoding="utf-8"))
        for pair in rec.get("z3_proof_pairs", []):
            p1 = (pdir / pair["phase1_smt2"]).read_text(encoding="utf-8")
            p2 = (pdir / pair["phase2_smt2"]).read_text(encoding="utf-8")
            s1 = z3.Solver()
            s1.from_string(p1)
            if s1.check() != z3.sat:
                raise ValueError(f"PHASE1_NOT_SAT: {rec_entry['folder']}/{pair['phase1_smt2']}")
            s2 = z3.Solver()
            s2.from_string(p2)
            if s2.check() != z3.unsat:
                raise ValueError(f"PHASE2_NOT_UNSAT: {rec_entry['folder']}/{pair['phase2_smt2']}")
            checked += 1
    return checked, f"ALL_PASSED ({checked} Two-Phase SAT->UNSAT proofs)"


def main() -> int:
    root = Path(__file__).resolve().parent
    manifest_bytes = (root / "MASTER_MANIFEST.json").read_bytes()
    manifest = json.loads(manifest_bytes.decode("utf-8"))
    for rel, expected in manifest["files"].items():
        fp = root / rel
        if not fp.is_file():
            raise FileNotFoundError(f"MISSING: {rel}")
        actual = sha256_file(fp)
        if actual != expected:
            raise ValueError(f"SHA256_MISMATCH: {rel}")
    sig_status = verify_signature(root, manifest_bytes)
    z3_count, z3_status = replay_z3(root)
    print(f"Files verified : {len(manifest['files'])}/{len(manifest['files'])} SHA-256 OK")
    print(f"Ed25519 root   : {sig_status}")
    print(f"Z3 proof replay: {z3_status}")
    return 0


if __name__ == "__main__":
    sys.exit(main())

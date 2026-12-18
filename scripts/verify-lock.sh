#!/usr/bin/env bash
# Copyright (c) 2026 Benjamin Stanley Frohman. Licensed under Apache-2.0.
#
# Truth Gate verification script for braarudosphaera-math-lean.
# Usage: bash scripts/verify-lock.sh [--require-locked]
# Exit 0 = pass, 1 = reject.
set -euo pipefail
cd "$(dirname "$0")/.."

REQUIRE_LOCKED=0
for arg in "$@"; do
  case "$arg" in
    --require-locked) REQUIRE_LOCKED=1 ;;
    *) echo "TRUTH GATE: REJECT unknown-arg-$arg"; exit 1 ;;
  esac
done

reject() { echo "TRUTH GATE: REJECT $1"; exit 1; }
stage() { echo "== $1"; }

LOCK="truth-gate.lock.json"
SEM="Semantics.lean"
[ -f "$LOCK" ] || reject missing-lock
[ -f "$SEM" ] || reject missing-semantics
[ -f "TRUTH_GATE.md" ] || reject missing-TRUTH_GATE.md
mkdir -p truth-gate-report

stage "1/4 static checks (lock status, independence, no rfl, provenance, hashes, forbidden tokens)"
python3 - "$LOCK" "$SEM" "$REQUIRE_LOCKED" <<'PY' | tee truth-gate-report/static-check.log
import hashlib, json, pathlib, re, sys

lock_path, sem_path, req_locked = sys.argv[1], sys.argv[2], int(sys.argv[3])
lock = json.loads(pathlib.Path(lock_path).read_text(encoding="utf-8"))
sem = pathlib.Path(sem_path).read_text(encoding="utf-8")

def die(msg):
    print("TRUTH GATE: REJECT " + msg)
    sys.exit(1)

sha = lambda s: hashlib.sha256(s.encode("utf-8")).hexdigest()

if req_locked:
    if lock.get("status") != "locked":
        die("lock-status-not-locked")
    if not lock.get("locked_by") or not lock.get("locked_on"):
        die("missing-locked-metadata")

tc = pathlib.Path("lean-toolchain").read_text(encoding="utf-8").strip()
if lock.get("toolchain") != tc:
    die(f"toolchain-mismatch: {lock.get('toolchain')} != {tc}")

rm = re.search(r"-- BEGIN PAPER TRANSCRIPTION\n(.*?)-- END PAPER TRANSCRIPTION", sem, re.S)
if not rm:
    die("missing-paper-transcription-region")
region = rm.group(1)

# Strip comments before alias scan
code = re.sub(r"/-.*?-/", "", region, flags=re.S)
code = re.sub(r"--[^\n]*", "", code)
for bad in [
    r"formal_claim",
    r"\bBraarudosphaera\b",
    r"Braarudosphaera_math",
    r"intended_correspondence",
    r"paper_claim_locked",
    r"formal_claim_proved",
    r"\bφ\b",
]:
    if re.search(bad, code):
        die("alias-in-paper-transcription:" + bad)

if sha(region) != lock.get("transcriptionRegionSha256"):
    die("hash-transcription-region-mismatch")

paper = lock.get("paper", {})
pfile = pathlib.Path(paper.get("path", ""))
if not pfile.is_file():
    die("missing-paper-file")
pbytes = pfile.read_bytes()
psha = hashlib.sha256(pbytes).hexdigest()
if psha != paper.get("sha256"):
    die("paper-sha256-mismatch")
if psha not in region:
    die("paper-sha256-missing-from-doc-comment")
if paper.get("path") not in region:
    die("paper-path-missing-from-doc-comment")
if "Verbatim English quote" not in region:
    die("missing-verbatim-quote-in-doc-comment")

def block(kind, name):
    m = re.search(r"^(%s %s\b.*?)(?=^\S|\Z)" % (kind, re.escape(name)), sem, re.S | re.M)
    if not m:
        die(f"missing-{kind}-{name}")
    return m.group(1).rstrip() + "\n"

pc = block("def", "paper_claim")
fc = block("def", "formal_claim")
ic = block("theorem", "intended_correspondence")
pl = block("theorem", "paper_claim_locked")

if sha(pc) != lock.get("paper_claim_sha256"):
    die("paper-claim-hash-mismatch")
if sha(fc) != lock.get("formal_claim_sha256"):
    die("formal-claim-hash-mismatch")

if not re.search(r"theorem intended_correspondence\s*:\s*formal_claim\s*↔\s*paper_claim\s*:=", ic):
    die("intended-correspondence-type-mismatch")

body = ic.split(":=", 1)[1]
if re.search(r"\bIff\.rfl\b|^\s*rfl\s*$|by\s+rfl\b|by\s+exact\s+rfl\b|\bIff\.of_eq\b|⟨id,\s*id⟩|Iff\.intro\s+id\s+id|Iff\.refl", body, re.M):
    die("rfl-correspondence-forbidden")
if "constructor" not in body:
    die("correspondence-must-be-two-directional")

if "intended_correspondence.mp" not in pl:
    die("public-theorem-not-via-intended_correspondence-mp")

# Scan every tracked .lean file for forbidden tokens
for lf in sorted(pathlib.Path(".").glob("*.lean")):
    txt = lf.read_text(encoding="utf-8")
    stripped = re.sub(r"/-.*?-/", "", txt, flags=re.S)
    stripped = re.sub(r"--[^\n]*", "", stripped)
    for tok in [r"\bsorry\b", r"\badmit\b", r"\bnative_decide\b", r"^\s*axiom\b"]:
        if re.search(tok, stripped, re.M):
            die(f"forbidden-token-{tok}-in-{lf}")

print("STATIC CHECKS PASS")
print(f"paper_path: {paper['path']}")
print(f"paper_sha256: {psha}")
print(f"transcriptionRegionSha256: {sha(region)}")
print(f"paper_claim_sha256: {sha(pc)}")
print(f"formal_claim_sha256: {sha(fc)}")
PY

stage "2/4 lake build Braarudosphaera_math Semantics"
lake build Braarudosphaera_math Semantics 2>&1 | tee truth-gate-report/lake-build.log

stage "3/4 #print axioms verification (AxiomsCheck.lean)"
lake env lean AxiomsCheck.lean 2>&1 | tee truth-gate-report/axioms-check.log

stage "4/4 verify standard axioms only"
python3 - truth-gate-report/axioms-check.log <<'PY' | tee truth-gate-report/axioms-summary.txt
import re, sys
ok = {"propext", "Classical.choice", "Quot.sound"}
lines = open(sys.argv[1], encoding="utf-8").read().splitlines()
found = {}
for l in lines:
    m = re.match(r"^'([^']+)' depends on axioms: \[(.*)\]$", l.strip())
    if m:
        name = m.group(1)
        axs = {a.strip() for a in m.group(2).split(",") if a.strip()}
        if not axs <= ok:
            print(f"TRUTH GATE: REJECT nonstandard-axioms {name}: {sorted(axs - ok)}")
            sys.exit(1)
        found[name] = sorted(axs)
    elif re.match(r"^'([^']+)' does not depend on any axioms$", l.strip()):
        found[re.match(r"^'([^']+)'", l.strip()).group(1)] = []

required = [
    "Braarudosphaera.euler_closure",
    "Braarudosphaera.phi_sq",
    "Braarudosphaera.cos_pi_div_five_eq_phi_half",
    "Braarudosphaera.skew_algebra",
    "Braarudosphaera.skew_formula_A",
    "Braarudosphaera.zero_tilt_tan",
    "Braarudosphaera.zero_tilt_skew",
    "intended_correspondence",
    "formal_claim_proved",
    "paper_claim_locked",
]
for req in required:
    if req not in found:
        print(f"TRUTH GATE: REJECT missing-axiom-report-for-{req}")
        sys.exit(1)

print(f"AXIOMS PASS: all {len(required)} required theorems depend only on standard axioms {sorted(ok)}")
PY

echo "TRUTH GATE: PASS"

#!/bin/bash
# Runs every test with the `typst` of this computer. Needs Python with pypdf for the links, and zbar for the codes.
set -euo pipefail
cd "$(dirname "$0")/.."
out=$(mktemp -d)
typst --version
typst compile --root . tests/cases.typ "$out/cases.pdf"
typst compile --root . tests/links.typ "$out/links.pdf"
python3 tests/pdflinks.py "$out/links.pdf" tests/links.txt
echo "--- the codes, read back from a picture"
typst compile --root . --ppi 200 tests/links.typ "$out/links.png"
python3 tests/qr.py "$out/links.png"
echo "--- what must stop with an error"
while IFS=$'\t' read -r call reason; do
  printf '#import "/src/address.typ": *\n#%s\n' "$call" > tests/wrong.typ
  if typst compile --root . tests/wrong.typ "$out/wrong.pdf" 2> "$out/wrong.log"; then
    echo "no error: $call"; exit 1
  fi
  grep -qF -- "$reason" "$out/wrong.log" || { echo "another error: $call"; cat "$out/wrong.log"; exit 1; }
  echo "stops: $call"
done < tests/wrong.txt
rm -f tests/wrong.typ
echo "all tests passed"

#!/usr/bin/env bash
# Usage: run-job.sh <kind> <arg>   kind = ch | pdf | cons
set -u
cd /d/Github/exer_pdisease_epi_book_ed2
kind="$1"; arg="$2"; model="gemini-4-hydrogen-high"
P=_gemini/prompts; R=_gemini/reports
case "$kind" in
  ch)
    bundle="_gemini/out/chapters/$arg.md"
    aps=$(head -1 "$bundle" | sed 's/.*APS chapter file: //')
    body="$(cat $P/02-aps-fidelity.md)

FILES TO READ (read-only; do not edit anything):
- Book chapter: $bundle (line-numbered; report locations as the original .qmd file name + line number)
- APS original: D:/OneDrive/Resource/expidem-exercise/$aps
Read both files completely before writing. If you cannot read the PDF, say so in the first line and stop."
    out="$R/raw-02-$arg" ;;
  pdf)
    start=$(echo "$arg" | sed -E 's/book-p0*([0-9]+)-.*/\1/')
    body="$(sed "s/{START}/$start/g" $P/01-pdf-layout.md)

FILE TO READ (read-only; do not edit anything): _gemini/out/pdf-parts/$arg.pdf
Inspect it visually page by page. If you cannot see page images, say so in the first line and stop."
    out="$R/raw-01-$arg" ;;
  cons)
    pass="$arg"
    sec=$(awk -v p="## Pass $pass" 'index($0,p)==1{f=1;print;next} /^## Pass /{f=0} f' $P/03-consistency.md)
    intro=$(awk '/^## Pass A/{exit} NR>4' $P/03-consistency.md)
    body="$intro

$sec

FILE TO READ (read-only; do not edit anything): _gemini/out/book-prose.md
Read the whole file (it is long; read it in chunks until the end). Do only Pass $pass."
    out="$R/raw-03-pass$pass" ;;
  cp)
    body="$(sed '1,/^-->/d' $P/04-copyright.md)

FILES TO READ (read-only; do not edit anything):
- R4PDE source: _gemini/out/r4pde-source.md (each file starts with '===== R4PDE FILE: name =====')
- Our book: _gemini/out/book-full.md (line-numbered)
Read both files completely (in chunks until the end) before writing."
    out="$R/raw-04-copyright" ;;
esac
[ -s "$out.json" ] && grep -q '| 1 |' "$out.json" && { echo "skip $out"; exit 0; }
prompt="$(cat $P/00-common-rules.md)

$body
$(cat _gemini/run/noninteractive.md)"
agy -p "$prompt" --model "$model" --mode plan --add-dir "D:/OneDrive/Resource/expidem-exercise" \
  --output-format json --print-timeout 40m > "$out.json" 2> "$out.stderr"
echo "$kind $arg exit $?"

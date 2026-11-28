<!-- Task 3: whole-book consistency.
     Attach _gemini/out/book-prose.md (≈200k tokens; code removed, chunk options kept).
     Use book-full.md (≈260k) instead if you also want code checked for symbol/variable consistency.
     Run the three passes below as three separate messages in the SAME conversation so the book stays in context.
     Paste 00-common-rules.md above Pass A. -->

The attached file is the whole book: every chapter in order, then `appendix-glossary.qmd` last.
Each file starts with `===== FILE: name =====` and every line has a `N| ` prefix.
First read the glossary file completely; it is the authority on terminology.

## Pass A — terminology (category `term`)
For every glossary entry, find uses in the chapters that break its rule:
- a Thai word marked "คำไทยใกล้เคียง ... (เล่มนี้ใช้ X)" used in prose instead of X;
- a "คำไทยในเล่ม" term written in a different Thai form;
- "การแจกแจง" used for dispersal or spatial pattern; "การกระจายเกิน" used at all;
- distribution/model names transliterated or translated instead of written in English.
Also list technical terms that appear in ≥ 3 chapters with ≥ 2 different Thai renderings and are NOT in the
glossary (category `term-missing`), giving each rendering with one location.
Ignore Thai glosses in parentheses right after the English term.

## Pass B — notation (category `symbol`)
Build a table of mathematical symbols (y, r, r_L, r_G, K, t, x, n, N, p, ρ, θ, α, β, λ, μ, σ², AUDPC, D, etc.):
symbol | meaning | first defined at (file:line). Then report:
- the same symbol used with a different meaning in another chapter without a local redefinition;
- the same quantity written with different symbols in different chapters;
- symbols used in an equation or in prose before being defined in that chapter.
Print the symbol table first, then the findings table.

## Pass C — structure and cross-chapter links
- `duplicate`: substantially the same explanation (≥ 1 paragraph) in two chapters; give both locations and say
  which one should become the main one and which should point to it with `@sec-`.
- `xref-missing`: a later chapter re-explains or relies on a concept treated in an earlier chapter without an
  `@sec-` reference to it.
- `label`: figure/table chunks missing `label`, `fig-cap`/`tbl-cap`; captions not in English; duplicate labels;
  `@fig-`/`@tbl-`/`@sec-`/`@eq-` references to labels that do not exist anywhere; "รูปที่"/"ตารางที่" typed right before `@fig-`/`@tbl-`.
- `citation-in-footnote`: an `@key` inside a footnote `^[...]` (breaks the PDF).
- `phrase`: overused stock phrases ("ในยุคปัจจุบัน", "กล่าวโดยสรุป", paragraphs starting with "อย่างไรก็ตาม")
  — report only if a chapter has ≥ 3; give counts per chapter instead of one row each.

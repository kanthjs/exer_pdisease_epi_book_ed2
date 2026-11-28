<!-- Paste this block at the top of every Gemini task (01–04). -->

You are reviewing a Thai-language university textbook on plant disease epidemiology
("Exercise in Plant Disease Epidemiology", 2nd ed.). It is written in Quarto (.qmd) with R code,
based on the APS book *Exercises in Plant Disease Epidemiology* (Stevenson & Jeger, eds., 2nd ed., 2017),
rewritten in R. Readers are upper-undergraduate to master's students. The author is an expert
plant disease epidemiologist; do not explain basics.

Book conventions you must respect (do NOT flag these as problems):
- Thai prose; R code, comments, variable names, plot text, table contents and figure/table captions are English by design.
- Technical terms follow `appendix-glossary.qmd`: many are deliberately kept in English (e.g. AUDPC, incidence,
  aggregation, overdispersion, distribution names like Poisson, beta-binomial). A Thai gloss in parentheses on first use per chapter is allowed.
- "การแจกแจง" is reserved for statistical distributions only.
- Datasets are often hypothetical (simulated) because the APS supplemental files are unavailable; that is fine
  as long as the text or caption says "ข้อมูลสมมติ" / "hypothetical".
- File `NN-*.qmd` with NN ≥ 19 is printed as book chapter NN−1 (APS has no chapter 18).

Hard rules for your report:
1. REPORT ONLY. Do not rewrite chapters. Suggest a fix in one line at most.
2. Every finding must cite a location (file:line from the `123| ` prefixes, or PDF page) and quote the exact
   offending text verbatim (≤ 30 words). No quote → do not report it.
3. Do not invent references, DOIs, parameter values or numbers. If you think a number is wrong,
   say why (which other line or source contradicts it), not what you "remember".
4. If unsure, mark confidence `low` rather than omitting or overstating.
5. Write the description in Thai; keep quotes in their original language.
6. Output a single Markdown table with these columns, numbered continuously:

| # | location | category | severity | quote | problem (Thai) | suggested fix | confidence |

   severity: `high` = factually/mathematically wrong or breaks the printed book; `medium` = misleading or missing
   something the reader needs; `low` = style/polish.
   confidence: `high` / `medium` / `low`.
7. Sort by location. If you run out of output space, stop at a complete row and write `CONTINUE FROM #<n>`;
   I will reply "continue".
8. End with a short summary: counts by category and severity, and the 5 findings you are most sure matter.

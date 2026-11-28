<!-- Task 1: page-by-page check of the printed PDF.
     Attach ONE file from _gemini/out/pdf-parts/ per conversation (e.g. book-p101-150.pdf).
     Replace {START} with the first page in the filename (e.g. 101). Paste 00-common-rules.md above this. -->

Task: page-by-page print-layout check of the attached PDF part. This part starts at page {START} of the
full book PDF; report locations as `p.<absolute page>` where absolute page = {START} + (page in this file) − 1.
Also give the printed page number from the footer if visible.

Look at EVERY page, one by one. Check:
- `thai-linebreak`: a Thai word split across lines in the wrong place, or a run of Thai text that overflows the
  right edge instead of wrapping.
- `crossref`: `??`, raw `@fig-...`, `@tbl-...`, `@sec-...`, `@eq-...` or a citation key printed literally.
- `margin`: margin notes, margin figures or captions overlapping each other, the body text, or running off the page;
  margin content far from the text it belongs to.
- `overflow`: tables, code, equations or URLs extending past the text block or page edge; truncated code lines.
- `figure`: figure text too small to read in print (smaller than ~6 pt), axis labels cut off, legend covering data,
  groups distinguishable only by colour (the book may be printed in black and white), blank or missing figure.
- `math`: symbols rendered as boxes, missing glyphs, misaligned or broken equations.
- `font`: tofu boxes, fallback fonts, mixed fonts in the same run of text, bold/italic not rendering.
- `page-break`: a heading alone at the bottom of a page, a single line of a paragraph alone at the top/bottom (widow/orphan),
  a large unexplained blank area, a figure separated from its caption.
- `toc-header`: wrong running headers/footers or page numbers.

Do not comment on the content or wording of the science — only what a print proofreader would see.
If a page has no problem, say nothing about it. At the end, list the pages you could not inspect clearly.

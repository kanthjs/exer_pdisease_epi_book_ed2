<!-- Task 4: similarity check against R for Plant Disease Epidemiology (Del Ponte, CC BY-NC 4.0).
     The book will be sold, so no text, figure design or worked example may be copied from R4PDE.
     Needs the R4PDE source: clone https://github.com/emdelponte/epidemiology-R yourself, then
       Rscript R/make-gemini-bundle.R "D:/path/to/epidemiology-R"
     Attach _gemini/out/r4pde-source.md AND _gemini/out/book-full.md. Paste 00-common-rules.md above this. -->

Task: find passages in OUR BOOK (book-full.md, Thai prose + English R code) that are too close to
R for Plant Disease Epidemiology (r4pde-source.md, English). Our book is allowed to use the r4pde R package and
its bundled datasets, and to cover the same well-known methods. What is NOT allowed is copying R4PDE's own
expression. Report, with both locations (our file:line and the R4PDE file + a short quote):

- `prose-copy`: Thai text that is a close translation of a specific R4PDE paragraph (same sentence order,
  same examples, same framing), not just the same textbook fact.
- `code-copy`: R code blocks that match an R4PDE block line-for-line or nearly so (same variable names, same
  sequence of steps, same plot settings), beyond a trivial 1–3 line function call.
- `example-copy`: the same worked example design (same dataset subset, same sequence of analyses, same figure
  layout) presented as our own.
- `figure-copy`: a plot that recreates an R4PDE figure's specific design.

For each finding, rate similarity: `verbatim`, `close-paraphrase`, `same-structure`. Ignore similarity that is
unavoidable (standard formulas, package function signatures, dataset names, standard ggplot idioms).
End with a list of the chapters of our book that look clean.

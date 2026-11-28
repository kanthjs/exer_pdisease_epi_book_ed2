<!-- Task 2: compare one book chapter with its APS original.
     Attach TWO files per conversation: the APS PDF (from D:\OneDrive\Resource\expidem-exercise\, name is on
     line 1 of the chapter bundle) and the matching _gemini/out/chapters/NN-*.md. One chapter per conversation.
     Paste 00-common-rules.md above this. -->

Task: compare the book chapter (`.md`, line-numbered Quarto source) with the APS original chapter (PDF).
The book is a rewrite in R, not a translation, so different wording, order, examples and simulated data are expected.
Find places where the book is WRONG or INCOMPLETE relative to the original:

- `concept-missing`: a concept, assumption, caveat or interpretation step the APS chapter teaches that the book omits
  and that a reader needs to do the exercises correctly. Quote the APS passage (with PDF page) AND the closest book line.
- `equation`: an equation that differs from the APS one in a way that changes its meaning (sign, exponent, index,
  parameter definition, missing term), or a symbol used before it is defined, or defined differently from APS
  without the book saying so. Check the algebra yourself.
- `contradiction`: a statement whose direction contradicts APS or contradicts the book's own R output/numbers.
  Pay special attention to comparative words: มากกว่า, น้อยกว่า, สูงกว่า, ต่ำกว่า, เร็วกว่า, ช้ากว่า,
  ไม่ต่างกัน, มีนัยสำคัญ, ดีที่สุด, เพิ่มขึ้น, ลดลง. For each, check what the numbers on nearby lines actually say.
- `method`: an analysis that is statistically weaker or different from APS without justification
  (e.g. wrong test for the data type, wrong distribution, ignoring a design feature like unbalanced or nested data).
- `exercise`: an exercise or question whose answer cannot be obtained from the chapter as written, or that is
  ambiguous, or that silently confounds two factors.
- `hypothetical-label`: simulated data used but not labelled as hypothetical in text or caption.
- `citation`: a claim attributed to a source, where the APS chapter attributes it differently. Do not propose new references.

Do not report: things the book adds beyond APS (that's allowed), style, Thai wording preferences, R coding style.
Before the table, write 3–5 sentences in Thai on how faithful the chapter is overall.

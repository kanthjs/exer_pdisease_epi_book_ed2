# Helpers for writing Thai prose from computed results with inline R.
# Kept outside the chapters so that code chunks stay English-only (CLAUDE.md section 5).
# Use in a chapter: source(here::here("R", "prose-helpers.R"))

# Thai wording for a test result at significance level alpha:
# "มีนัยสำคัญ" (significant) or "ไม่มีนัยสำคัญ" (not significant).
sig_word <- function(p, alpha = 0.05) {
  if (p < alpha) "มีนัยสำคัญ" else "ไม่มีนัยสำคัญ"
}

# "ต่างจาก" or "ไม่ต่างจาก" for a test of difference from a reference value, so that prose reads
# "ต่างจาก 0 อย่างมีนัยสำคัญ" / "ไม่ต่างจาก 0 อย่างมีนัยสำคัญ" (use with the fixed phrase "อย่างมีนัยสำคัญ").
sig_diff <- function(p, alpha = 0.05) {
  if (p < alpha) "ต่างจาก" else "ไม่ต่างจาก"
}

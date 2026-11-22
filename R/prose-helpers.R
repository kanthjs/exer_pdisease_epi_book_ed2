# Helpers for writing Thai prose from computed results with inline R.
# Kept outside the chapters so that code chunks stay English-only (CLAUDE.md section 5).
# Use in a chapter: source(here::here("R", "prose-helpers.R"))

# Thai wording for a test result at significance level alpha:
# "มีนัยสำคัญ" (significant) or "ไม่มีนัยสำคัญ" (not significant).
sig_word <- function(p, alpha = 0.05) {
  if (p < alpha) "มีนัยสำคัญ" else "ไม่มีนัยสำคัญ"
}

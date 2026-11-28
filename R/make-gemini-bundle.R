# Build review bundles for an external long-context model (Gemini).
# Output goes to _gemini/out/ (git-ignored). Prompts live in _gemini/prompts/.
#
# Usage (from project root):
#   Rscript R/make-gemini-bundle.R
#   Rscript R/make-gemini-bundle.R "D:/path/to/epidemiology-R"   # also bundle R4PDE source for task 4
#
# Every source line is prefixed with its line number so the model can report file:line.

args <- commandArgs(trailingOnly = TRUE)
r4pde_dir <- if (length(args) >= 1) args[[1]] else NA_character_

root <- here::here()
out <- file.path(root, "_gemini", "out")
aps_dir <- "D:/OneDrive/Resource/expidem-exercise"
book_pdf <- file.path(root, "_book", "Exercise-in-Plant-Disease-Epidemiology.pdf")

dir.create(file.path(out, "chapters"), recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(out, "pdf-parts"), recursive = TRUE, showWarnings = FALSE)

cfg <- yaml::read_yaml(file.path(root, "_quarto.yml"))
files <- c(cfg$book$chapters, cfg$book$appendices)

read_utf8 <- function(f) readLines(f, encoding = "UTF-8", warn = FALSE)

# Number lines; with prose_only = TRUE drop code inside chunks but keep #| options
# (label, fig-cap, tbl-cap) and leave a marker so line numbers stay true to the source.
number_file <- function(f, prose_only = FALSE) {
  x <- read_utf8(file.path(root, f))
  n <- seq_along(x)
  keep <- rep(TRUE, length(x))
  if (prose_only) {
    fence <- grepl("^\\s*```", x)
    inside <- (cumsum(fence) %% 2 == 1) & !fence
    keep <- !inside | grepl("^\\s*#\\|", x)
  }
  body <- sprintf("%d| %s", n, x)
  if (prose_only) body[!keep] <- NA
  body <- body[!is.na(body)]
  c(sprintf("===== FILE: %s (%d lines) =====", f, length(x)), body,
    sprintf("===== END FILE: %s =====", f), "")
}

# Book chapter number as printed: files 01-17 keep their number, 19+ shift down by one (no APS ch. 18).
book_chapter <- function(f) {
  nn <- suppressWarnings(as.integer(sub("^(\\d+)-.*", "\\1", f)))
  if (is.na(nn) || nn == 0) return(NA_integer_)
  if (nn >= 19) nn - 1L else nn
}
aps_pdf <- function(f) {
  nn <- suppressWarnings(as.integer(sub("^(\\d+)-.*", "\\1", f)))
  if (is.na(nn) || nn == 0) return(NA_character_)
  hit <- list.files(aps_dir, pattern = sprintf("^chapter-%d-.*\\.pdf$", nn))
  if (length(hit)) hit[[1]] else NA_character_
}

write_utf8 <- function(x, path) {
  con <- file(path, open = "w", encoding = "UTF-8")
  on.exit(close(con))
  writeLines(x, con)
}

# 1) Whole book, full and prose-only (task 3)
write_utf8(unlist(lapply(files, number_file)), file.path(out, "book-full.md"))
write_utf8(unlist(lapply(files, number_file, prose_only = TRUE)), file.path(out, "book-prose.md"))

# 2) One file per chapter, paired with its APS original (task 2)
manifest <- data.frame(file = files,
                       book_chapter = vapply(files, book_chapter, integer(1)),
                       aps_pdf = vapply(files, aps_pdf, character(1)),
                       row.names = NULL)
for (i in which(!is.na(manifest$aps_pdf))) {
  f <- manifest$file[[i]]
  head <- c(sprintf("Book chapter %d = APS chapter file: %s", manifest$book_chapter[[i]], manifest$aps_pdf[[i]]), "")
  write_utf8(c(head, number_file(f)), file.path(out, "chapters", sub("\\.qmd$", ".md", f)))
}
write.csv(manifest, file.path(out, "manifest.csv"), row.names = FALSE, fileEncoding = "UTF-8")

# 3) Book PDF in 50-page parts (task 1)
if (file.exists(book_pdf)) {
  n_pages <- pdftools::pdf_info(book_pdf)$pages
  starts <- seq(1, n_pages, by = 50)
  for (s in starts) {
    e <- min(s + 49, n_pages)
    qpdf::pdf_subset(book_pdf, pages = s:e,
                     output = file.path(out, "pdf-parts", sprintf("book-p%03d-%03d.pdf", s, e)))
  }
} else {
  message("No book PDF; run quarto render --to thai-book-pdf first.")
}

# 4) R4PDE source for the copyright check (task 4), only if a local clone is given
if (!is.na(r4pde_dir) && dir.exists(r4pde_dir)) {
  r4 <- list.files(r4pde_dir, pattern = "\\.qmd$", full.names = TRUE)
  txt <- unlist(lapply(r4, function(f) c(sprintf("===== R4PDE FILE: %s =====", basename(f)), read_utf8(f), "")))
  write_utf8(txt, file.path(out, "r4pde-source.md"))
}

# Size report (rough token estimate: ~1 token per 3 chars for mixed Thai/English/code)
sz <- list.files(out, pattern = "\\.md$", full.names = TRUE)
info <- data.frame(file = basename(sz), chars = vapply(sz, function(f) sum(nchar(read_utf8(f))), numeric(1)))
info$approx_tokens_k <- round(info$chars / 3 / 1000)
print(info, row.names = FALSE)
cat("\nChapter bundles:", length(list.files(file.path(out, "chapters"))),
    "| PDF parts:", length(list.files(file.path(out, "pdf-parts"))), "\n")

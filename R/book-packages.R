# Find the R packages that the chapters use.
# Shared by R/update-lockfile.R and appendix-r-versions.qmd.

book_packages <- function(dir = ".") {
  files <- list.files(dir, "^[0-9]{2}-.*\\.qmd$", full.names = TRUE)
  # chapter numbers in the book: the source has no file 18 (and 00 is the preface)
  file_no <- as.integer(substr(basename(files), 1, 2))
  chapter <- ifelse(file_no > 18, file_no - 1L, file_no)

  find_in <- function(file) {
    x <- readLines(file, encoding = "UTF-8", warn = FALSE)
    pattern <- paste0(
      "(?<=library\\()[A-Za-z][A-Za-z0-9.]+|",
      "(?<=requireNamespace\\(\")[A-Za-z][A-Za-z0-9.]+|",
      "\\b[A-Za-z][A-Za-z0-9.]+(?=:::?[A-Za-z])"
    )
    unique(unlist(regmatches(x, gregexpr(pattern, x, perl = TRUE))))
  }

  found <- lapply(files, find_in)
  long <- data.frame(
    package = unlist(found),
    chapter = rep(chapter, lengths(found))
  )
  out <- aggregate(chapter ~ package, long, \(x) list(sort(unique(x))))
  out[order(tolower(out$package)), ]
}

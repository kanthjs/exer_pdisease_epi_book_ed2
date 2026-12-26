# Record the R package versions used by the book in renv.lock.
# Run from the project root after a full, checked render:
#   Rscript R/update-lockfile.R
# renv is used only to write the file. The project is not activated, so
# rendering keeps using the normal R library.

source("R/book-packages.R")

# ragg draws the figures and rmarkdown runs the chunks; no chapter loads them
pkgs <- c(book_packages()$package, "ragg", "rmarkdown")

missing <- pkgs[!vapply(pkgs, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing) > 0) {
  stop("Not installed: ", paste(missing, collapse = ", "))
}

# version 1 keeps the file short (no copy of each DESCRIPTION file)
options(renv.lockfile.version = 1)

renv::snapshot(
  project = ".", library = .libPaths(), lockfile = "renv.lock",
  packages = pkgs, prompt = FALSE
)

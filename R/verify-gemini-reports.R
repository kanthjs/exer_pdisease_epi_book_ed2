# Parse Gemini review reports (_gemini/reports/raw-*.json) into one table and check, for each
# finding on a .qmd file, whether the quoted text really appears at the reported line (±3 lines).
# Usage: Rscript R/verify-gemini-reports.R   -> _gemini/reports/findings.csv
library(stringr)

root <- here::here()
rep_dir <- file.path(root, "_gemini", "reports")
files <- list.files(rep_dir, pattern = "^raw-.*\\.json$", full.names = TRUE)

norm <- function(x) {
  x |> str_remove_all("`") |> str_replace_all("\\\\\\|", "|") |>
    str_replace_all("\\s+", " ") |> str_trim()
}

parse_report <- function(f) {
  r <- tryCatch(jsonlite::fromJSON(f)$response, error = function(e) NULL)
  if (is.null(r) || !nzchar(r)) return(NULL)
  rows <- str_subset(str_split_1(r, "\n"), "^\\|\\s*\\d+\\s*\\|")
  if (!length(rows)) return(NULL)
  cells <- lapply(rows, function(l) {
    x <- str_split_1(str_remove(str_remove(l, "^\\|"), "\\|\\s*$"), "(?<!\\\\)\\|") |> str_trim()
    n <- length(x)
    if (n < 8) return(NULL)
    # columns: # location category severity quote problem fix confidence; extra pipes belong to the quote
    data.frame(n = x[1], location = x[2], category = x[3], severity = x[4],
               quote = paste(x[5:(n - 3)], collapse = "|"), problem = x[n - 2],
               fix = x[n - 1], confidence = x[n])
  })
  out <- do.call(rbind, cells)
  if (is.null(out)) return(NULL)
  out$report <- str_remove(str_remove(basename(f), "^raw-"), "\\.json$")
  out
}

all <- do.call(rbind, lapply(files, parse_report))
all$category <- norm(all$category); all$severity <- norm(all$severity); all$confidence <- norm(all$confidence)

file_cache <- new.env()
get_lines <- function(f) {
  if (is.null(file_cache[[f]])) {
    p <- file.path(root, f)
    file_cache[[f]] <- if (file.exists(p)) readLines(p, encoding = "UTF-8", warn = FALSE) else character()
  }
  file_cache[[f]]
}

check_one <- function(loc, quote) {
  m <- str_match(norm(loc), "([0-9A-Za-z_.-]+\\.qmd)\\s*:\\s*L?(\\d+)")
  if (is.na(m[1, 1])) return(if (str_detect(loc, "p\\.?\\s*\\d+")) "pdf-page" else "no-file-loc")
  x <- get_lines(m[1, 2])
  if (!length(x)) return("file-missing")
  line <- as.integer(m[1, 3])
  # "APS: ...; Book: ..." quotes: only the book part can be checked here
  q <- if (str_detect(quote, "Book:")) str_remove(quote, "^.*Book:") else quote
  q <- q |> str_replace_all(fixed('\\"'), '"') |> str_remove_all('"') |> norm()
  pieces <- str_split_1(q, "\\s*(\\.\\.\\.|…)\\s*") |> str_subset(".{4,}")
  if (!length(pieces)) return("no-quote")
  win <- norm(str_remove_all(paste(x[max(1, line - 3):min(length(x), line + 3)], collapse = " "), "\"")) 
  whole <- norm(str_remove_all(paste(x, collapse = " "), "\""))
  hit_win <- all(vapply(pieces, \(p) str_detect(win, fixed(p)), logical(1)))
  hit_any <- all(vapply(pieces, \(p) str_detect(whole, fixed(p)), logical(1)))
  if (hit_win) "ok" else if (hit_any) "quote-elsewhere" else "quote-not-found"
}

all$check <- mapply(check_one, all$location, all$quote)
write.csv(all, file.path(rep_dir, "findings.csv"), row.names = FALSE, fileEncoding = "UTF-8")
print(table(all$report, all$check))
cat("\nTotal findings:", nrow(all), "\n")
print(table(all$check, all$severity))

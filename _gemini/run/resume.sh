#!/usr/bin/env bash
# Re-run every job that has no finished report yet (finished = report contains a "| 1 |" row).
cd /d/Github/exer_pdisease_epi_book_ed2
xargs -P 3 -L 1 _gemini/run/run-job.sh < _gemini/run/jobs.txt > _gemini/run/resume.log 2>&1
Rscript R/verify-gemini-reports.R
grep -L '| 1 |' _gemini/reports/raw-*.json

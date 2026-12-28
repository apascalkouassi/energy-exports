# Phase 0, Day 1 — environment check. Run this first; it installs nothing.
# It reports your R version and which Phase 0 packages are missing.

pkgs <- c("tidyverse", "data.table", "arrow", "duckdb", "fixest", "eurostat")

cat("R version:", R.version.string, "\n\n")
installed <- rownames(installed.packages())
missing <- setdiff(pkgs, installed)

if (length(missing) == 0) {
  cat("All Phase 0 packages are installed. You are ready for Day 2.\n")
} else {
  cat("Missing packages:", paste(missing, collapse = ", "), "\n")
  cat("Install ONLY these, then re-run this script:\n")
  cat(sprintf('install.packages(c(%s))\n',
              paste(sprintf('"%s"', missing), collapse = ", ")))
}

# Sanity check: can each installed package actually load?
for (p in intersect(pkgs, installed)) {
  ok <- suppressPackageStartupMessages(
    requireNamespace(p, quietly = TRUE)
  )
  cat(sprintf("%-12s %s\n", p, if (ok) "loads OK" else "INSTALLED BUT FAILS TO LOAD"))
}

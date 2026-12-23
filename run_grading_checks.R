# Usage: Rscript run_grading_checks.R graded_week_12.csv [graded_week_13.csv ...]
script <- sub("^--file=", "", grep("^--file=", commandArgs(), value = TRUE)[1])
source(file.path(dirname(normalizePath(script)), "cfb_v2", "grading_checks.R"))
files <- commandArgs(trailingOnly = TRUE)
if (!length(files)) stop("Give one or more graded CSV files.", call. = FALSE)
games <- do.call(rbind, lapply(files, function(file) {
  standardize_graded_games(utils::read.csv(file, stringsAsFactors = FALSE, check.names = FALSE))
}))
duplicates <- !is.na(games$game_id) & duplicated(games$game_id)
if (any(duplicates)) {
  stop(sum(duplicates), " game(s) appear more than once. Use one graded card per game.", call. = FALSE)
}
games <- combine_graded_games(games)
cat(format_grading_checks(run_grading_checks(games)), sep = "\n")

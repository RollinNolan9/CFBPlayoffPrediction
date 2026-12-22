# Season-level sanity checks on graded games. Verdicts are WARNING, OK, or NOT ENOUGH DATA.

GRADING_CHECK_LIMITS <- list(
  minimum_games = 50L,
  market_ratio = 0.90,
  claimed_ratio = 1.25,
  calibration_z = 2.5
)

standardize_graded_games <- function(data) {
  data <- as.data.frame(data, stringsAsFactors = FALSE)
  column <- function(candidates) {
    hit <- intersect(candidates, names(data))
    if (length(hit)) suppressWarnings(as.numeric(data[[hit[1]]])) else rep(NA_real_, nrow(data))
  }
  actual <- column(c("actual_margin", "score_diff"))
  from_score <- column(c("home_score", "home_points")) - column(c("away_score", "away_points"))
  actual[is.na(actual)] <- from_score[is.na(actual)]
  out <- data.frame(
    game_id = if ("game_id" %in% names(data)) as.character(data$game_id) else
      rep(NA_character_, nrow(data)),
    projected = column(c("expected_margin", "pred_margin")),
    home_spread = column(c("market_home_spread", "close_spread_home")),
    home_win = column(c("home_win_probability", "home_win_prob")),
    claimed_sd = column(c("margin_sd", "margin_sigma")),
    actual = actual, stringsAsFactors = FALSE
  )
  if (any(out$home_win < 0 | out$home_win > 1, na.rm = TRUE)) {
    stop("Win probabilities must be between 0 and 1.", call. = FALSE)
  }
  # The error implied by the published probability is what readers actually see.
  implied <- out$projected / stats::qnorm(out$home_win)
  usable <- is.finite(implied) & implied > 0 & abs(out$projected) >= 0.5
  out$claimed_sd[usable] <- implied[usable]
  out[is.finite(out$projected) & is.finite(out$actual), , drop = FALSE]
}

run_grading_checks <- function(data, limits = GRADING_CHECK_LIMITS) {
  games <- standardize_graded_games(data)
  rmse <- function(x) if (length(x)) sqrt(mean(x^2)) else NA_real_
  verdict <- function(n, bad) {
    if (n < limits$minimum_games) "NOT ENOUGH DATA" else if (bad) "WARNING" else "OK"
  }

  lined <- games[is.finite(games$home_spread), , drop = FALSE]
  model_error <- rmse(lined$actual - lined$projected)
  market_error <- rmse(lined$actual + lined$home_spread)
  market <- list(
    n = nrow(lined), model = model_error, market = market_error,
    status = verdict(nrow(lined), model_error < limits$market_ratio * market_error)
  )

  claimed_games <- games[is.finite(games$claimed_sd) & games$claimed_sd > 0, , drop = FALSE]
  claimed_error <- rmse(claimed_games$claimed_sd)
  actual_error <- rmse(claimed_games$actual - claimed_games$projected)
  claimed <- list(
    n = nrow(claimed_games), claimed = claimed_error, actual = actual_error,
    status = verdict(nrow(claimed_games), actual_error > limits$claimed_ratio * claimed_error)
  )

  # Ties and exact coin flips have no favorite to grade.
  graded <- games[is.finite(games$home_win) & games$home_win != 0.5 & games$actual != 0, ,
                  drop = FALSE]
  chance <- pmax(graded$home_win, 1 - graded$home_win)
  won <- (graded$home_win > 0.5) == (graded$actual > 0)
  z_score <- function(p, w) (sum(w) - sum(p)) / sqrt(sum(p * (1 - p)))
  z <- if (length(chance)) z_score(chance, won) else NA_real_
  bin <- cut(chance, c(0.5, 0.6, 0.7, 0.8, 0.9, 1), include.lowest = TRUE,
             labels = c("50-60%", "60-70%", "70-80%", "80-90%", "90-100%"))
  buckets <- do.call(rbind, lapply(levels(bin), function(level) {
    keep <- which(bin == level)
    if (!length(keep)) return(NULL)
    data.frame(range = level, games = length(keep), claimed = mean(chance[keep]),
               actual = mean(won[keep]), stringsAsFactors = FALSE)
  }))
  calibration <- list(
    n = length(chance), claimed = mean(chance), actual = mean(won), z = z,
    brier = mean((chance - won)^2), buckets = buckets,
    status = verdict(length(chance), !is.finite(z) || abs(z) > limits$calibration_z)
  )
  list(market = market, claimed = claimed, calibration = calibration)
}

format_grading_checks <- function(checks) {
  points <- function(x) if (is.finite(x)) sprintf("%.1f", x) else "NA"
  pct <- function(x) ifelse(is.finite(x), sprintf("%.1f%%", 100 * x), "NA")
  explain <- function(check, warning) if (check$status == "WARNING") paste0("  - ", warning)
  m <- checks$market; s <- checks$claimed; p <- checks$calibration
  c(
    "## Model Health Checks", "",
    paste0("- **", m$status, "** Model vs. betting line: model misses by ", points(m$model),
           ", line by ", points(m$market), " (RMSE, ", m$n, " games)."),
    explain(m, "The model looks far better than the line. Assume a bug or data leak until proven otherwise."),
    paste0("- **", s$status, "** Claimed vs. real error: probabilities assume ", points(s$claimed),
           " points, real misses are ", points(s$actual), " (", s$n, " games)."),
    explain(s, "Win probabilities are built on an error that is too small. Recalibrate before publishing."),
    paste0("- **", p$status, "** Win probabilities: favorites given ", pct(p$claimed),
           " on average, won ", pct(p$actual), " (", p$n, " games, Brier ",
           if (is.finite(p$brier)) sprintf("%.3f", p$brier) else "NA", ")."),
    explain(p, "Favorites are not winning as often as the published numbers say they should."),
    if (!is.null(p$buckets)) c(
      "", "| Published chance | Games | Average claimed | Actually won |", "|---|---:|---:|---:|",
      paste0("| ", p$buckets$range, " | ", p$buckets$games, " | ", pct(p$buckets$claimed),
             " | ", pct(p$buckets$actual), " |")
    )
  )
}

# Restores names that standardize_graded_games() accepts, one row per game.
combine_graded_games <- function(games) {
  names(games) <- c("game_id", "expected_margin", "market_home_spread",
                    "home_win_probability", "margin_sd", "actual_margin")
  games[is.na(games$game_id) | !duplicated(games$game_id), , drop = FALSE]
}

# Each game counts once, using the most recently written grade for it.
read_graded_season <- function(directory) {
  files <- list.files(directory, "^grading_[0-9]{8}\\.csv$", recursive = TRUE, full.names = TRUE)
  files <- files[order(file.info(files)$mtime, decreasing = TRUE)]
  frames <- lapply(files, function(file) standardize_graded_games(utils::read.csv(
    file, stringsAsFactors = FALSE, check.names = FALSE, na.strings = c("", "NA", "N/A", "null"),
    colClasses = c(game_id = "character")
  )))
  games <- do.call(rbind, frames)
  if (is.null(games)) return(games)
  combine_graded_games(games)
}

season_output_directory <- function(path, season) {
  directory <- dirname(path)
  current <- directory
  while (dirname(current) != current) {
    if (basename(current) == as.character(season)) return(current)
    current <- dirname(current)
  }
  directory
}

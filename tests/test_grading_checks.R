library(testthat)
root <- if (file.exists("run_grading_checks.R")) "." else ".."
source(file.path(root, "cfb_v2", "grading_checks.R"))

make_card <- function(n = 600, claimed = 16, noise = 16) {
  set.seed(11)
  margin <- rnorm(n, 0, 10)
  data.frame(
    game_id = as.character(seq_len(n)), pred_margin = margin,
    home_win_prob = pnorm(margin / claimed), close_spread_home = -margin + rnorm(n, 0, 3),
    score_diff = margin + rnorm(n, 0, noise)
  )
}
statuses <- function(x) unname(vapply(run_grading_checks(x), `[[`, "", "status"))

test_that("an honest model passes and the sigma 7 bug is caught", {
  expect_equal(statuses(make_card()), rep("OK", 3))
  bad <- run_grading_checks(make_card(claimed = 7.02))
  expect_equal(bad$claimed$status, "WARNING")
  expect_equal(bad$calibration$status, "WARNING")
  expect_equal(bad$claimed$claimed, 7.02, tolerance = 1e-6)
})

test_that("a model that crushes the line is flagged", {
  leaked <- make_card()
  leaked$pred_margin <- leaked$score_diff + rnorm(600, 0, 7)
  expect_equal(run_grading_checks(leaked)$market$status, "WARNING")
})

test_that("small or incomplete cards never pass silently", {
  expect_equal(statuses(make_card(20)), rep("NOT ENOUGH DATA", 3))
  expect_equal(statuses(make_card(0)), rep("NOT ENOUGH DATA", 3))
  no_probability <- make_card()
  no_probability$home_win_prob <- NULL
  expect_equal(statuses(no_probability), c("OK", "NOT ENOUGH DATA", "NOT ENOUGH DATA"))
  expect_true(any(grepl("NOT ENOUGH DATA", format_grading_checks(run_grading_checks(make_card(0))))))
})

test_that("season totals count each game once and use the newest grade", {
  season <- file.path(tempfile(), "2026")
  for (week in c("week_1", "week_2")) dir.create(file.path(season, week), recursive = TRUE)
  old <- file.path(season, "week_1", "grading_20260901.csv")
  new <- file.path(season, "week_2", "grading_20260908.csv")
  card <- data.frame(game_id = c("1", "2"), expected_margin = 3, market_home_spread = -3,
                     home_win_probability = .6, margin_sd = 12, actual_margin = c(1, NA))
  write.csv(card, old, row.names = FALSE)
  card$actual_margin <- c(7, 10)
  write.csv(card, new, row.names = FALSE)
  Sys.setFileTime(old, Sys.time() - 60)
  games <- read_graded_season(season_output_directory(new, 2026))
  expect_equal(games$actual_margin, c(7, 10))
})

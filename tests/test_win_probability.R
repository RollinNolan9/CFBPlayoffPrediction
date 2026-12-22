library(testthat)
root <- if (file.exists("cfb_model_rebuild.R")) "." else ".."
source(file.path(root, "cfb_model_rebuild.R"))

make_games <- function(n = 240) {
  set.seed(7)
  data.frame(
    year = rep(2022:2025, length.out = n), home = "H", away = "A",
    a = rnorm(n), b = rnorm(n), c = rnorm(n)
  ) |> transform(score_diff = 5 * a + rnorm(n, 0, 15))
}

test_that("copies of a game never cross folds and each game is scored once", {
  game <- rep(1:50, times = rep(1:5, 10))
  set.seed(1)
  folds <- grouped_cv_folds(game)
  for (i in seq_along(folds$index)) {
    expect_length(intersect(game[folds$index[[i]]], game[folds$indexOut[[i]]]), 0)
  }
  expect_equal(sort(game[unlist(folds$indexOut)]), 1:50)
})

test_that("training reports noise-sized error and calibrated probabilities", {
  bundle <- train_margin_model(make_games(), 2022:2025, c("a", "b", "c"))
  expect_gt(bundle$margin_sigma, 13)
  expect_lt(bundle$margin_sigma, 20)
  pred <- predict_model_table(bundle, make_games()[1:5, ])
  expect_equal(pred$home_win_prob, pnorm(pred$pred_margin / bundle$margin_sigma))

  legacy <- bundle
  legacy$margin_sigma <- NULL
  expect_warning(old <- predict_model_table(legacy, make_games()[1:5, ]), "recalibrate")
  expect_true(all(is.na(old$home_win_prob)))
  fixed <- recalibrate_margin_sigma(legacy)
  expect_equal(fixed$margin_sigma, bundle$margin_sigma, tolerance = 0.1)
  expect_identical(predict_model_table(fixed, make_games()[1:5, ])$pred_margin, pred$pred_margin)
})

test_that("win probability is symmetric and rejects a missing sigma", {
  expect_equal(win_probability(c(-5, 0, 5), 16.8), pnorm(c(-5, 0, 5) / 16.8))
  expect_equal(sum(win_probability(c(-5, 5), 16.8)), 1)
  expect_error(win_probability(5, NA_real_), "positive")
})

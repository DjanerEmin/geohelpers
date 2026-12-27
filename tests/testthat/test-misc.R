test_that("closest_date() works for several targets, NA and ties", {
  among <- c("2010-05-01", NA, "2010-01-01")
  expect_equal(closest_date(among, "2010-01-05"), as.Date("2010-01-01"))
  expect_equal(closest_date(among, c("2010-01-05", "2011-01-01")), as.Date(c("2010-01-01", "2010-05-01")))
  expect_equal(closest_date(c("2010-01-03", "2010-01-01"), "2010-01-02"), as.Date("2010-01-01"))
})

test_that("majority() keeps the type", {
  expect_identical(majority(c(1, 2, 2, NA, NA, NA)), 2)
  expect_identical(majority(c("b", "a", "b")), "b")
  expect_identical(majority(c(3L, 1L)), 1L)
})

test_that("df_split() makes n chunks or chunks of a size", {
  d <- data.frame(i = 1:10)
  expect_equal(unname(purrr::map_int(df_split(d, n = 3), nrow)), c(4, 3, 3))
  expect_length(df_split(d, n = 6), 6)
  expect_equal(unname(purrr::map_int(df_split(d, size = 4), nrow)), c(4, 4, 2))
  expect_equal(do.call(rbind, df_split(d, n = 3))$i, 1:10)
  expect_error(df_split(d), "either")
})

test_that("small helpers", {
  expect_equal(percent_of_total(c(1, 1, 2)), c(25, 25, 50))
  expect_equal(percent_of_total(c(1, NA, 3), na.rm = TRUE), c(25, NA, 75))
  d <- data.frame(id = 1:5, z = c(9, 2, 3, NA, 1))
  expect_equal(slice_around_max(d, "z", 1)$id, 1:2)
  expect_equal(dim(slice_around_max(as.matrix(d), 2)), c(1, 2))
  expect_equal(nrow(slice_around_max(data.frame(z = NA_real_), "z")), 0)
  # values of ggplot2::scale_colour_hue()
  expect_equal(gg_color_hue(3), c("#F8766D", "#00BA38", "#619CFF"))
})

test_that("accuracy_assessment() assigns user's and producer's accuracy", {
  # rows are the prediction: 10 predicted as a, 8 of them are right
  m <- matrix(c(8, 4, 2, 6), 2, dimnames = list(c("a", "b"), c("a", "b")))
  x <- accuracy_assessment(m)
  expect_equal(x$classes$user, c(8 / 10, 6 / 10))
  expect_equal(x$classes$producer, c(8 / 12, 6 / 8))
  expect_equal(x$overall, 14 / 20)
  # chance agreement: (10 * 12 + 10 * 8) / 20 = 10
  expect_equal(x$kappa, (14 - 10) / (20 - 10))
  expect_equal(unname(x$matrix[c("a", "b"), "UA"]), c(0.8, 0.6))
  expect_equal(unname(x$matrix["PA", c("a", "b")]), c(8 / 12, 6 / 8))
  expect_error(accuracy_assessment(m[, 2:1]), "same classes")
})

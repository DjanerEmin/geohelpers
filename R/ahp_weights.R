#' Weights from pairwise comparisons
#'
#' Analytic hierarchy process (AHP): turns a matrix of pairwise comparisons into
#' weights, using the main eigenvector.
#'
#' @param x square matrix. `x[i, j]` tells how much more important factor `i` is
#'   than factor `j` (1 to 9), and `x[j, i]` is `1 / x[i, j]`.
#'
#' @return A list with
#' * `weights`: the weights, with sum 1 and the names of `x`
#' * `consistency`: the consistency ratio. Above 0.1 the comparisons contradict
#'   each other and should be revised. `NA` for more than 10 factors.
#' @references Saaty, T. L. (1980). The Analytic Hierarchy Process. McGraw-Hill.
#' @seealso [r_weighted_sum()]
#' @export
#'
#' @examples
#' x <- matrix(c(1, 1 / 2, 1 / 4, 2, 1, 1 / 2, 4, 2, 1), 3)
#' dimnames(x) <- rep(list(c("slope", "roads", "landcover")), 2)
#' ahp_weights(x)
ahp_weights <- function(x) {
  x <- as.matrix(x)
  if (!is.numeric(x) || nrow(x) != ncol(x)) {
    stop("`x` must be a square numeric matrix.", call. = FALSE)
  }
  if (any(x <= 0) || max(abs(x * t(x) - 1)) > 0.05) {
    stop("`x[j, i]` must be 1 / `x[i, j]` for all pairs.", call. = FALSE)
  }
  n <- nrow(x)
  e <- eigen(x)
  main <- which.max(Re(e$values))
  v <- abs(Re(e$vectors[, main]))

  # random index of Saaty for 1 to 10 factors
  random <- c(0, 0, 0.58, 0.90, 1.12, 1.24, 1.32, 1.41, 1.45, 1.49)
  ratio <- if (n <= 2) {
    0
  } else if (n > 10) {
    NA_real_
  } else {
    (Re(e$values[main]) - n) / (n - 1) / random[n]
  }

  names <- if (is.null(colnames(x))) rownames(x) else colnames(x)
  list(
    weights = stats::setNames(v / sum(v), names),
    consistency = max(0, ratio)
  )
}

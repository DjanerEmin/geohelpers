#' Accuracy assessment
#'
#' Overall, user's and producer's accuracy and Cohen's kappa from an error
#' matrix.
#'
#' @param table square error matrix with the prediction in the rows and the
#'   reference (truth) in the columns, as from `table(prediction, reference)` or
#'   [terra::crosstab()]
#'
#' @return A list with
#' * `matrix`: the error matrix with sums, user's accuracy (`UA`, by row) and
#'   producer's accuracy (`PA`, by column)
#' * `classes`: tibble with `class`, `user` and `producer`
#' * `overall`: overall accuracy
#' * `kappa`: Cohen's kappa
#'
#' All accuracies are fractions between 0 and 1.
#' @export
#'
#' @examples
#' prediction <- c("forest", "forest", "water", "water", "water")
#' reference <- c("forest", "water", "water", "water", "water")
#' accuracy_assessment(table(prediction, reference))
accuracy_assessment <- function(table) {
  m <- unclass(as.matrix(table))
  if (nrow(m) != ncol(m) || !identical(rownames(m), colnames(m))) {
    stop("`table` must have the same classes in rows and columns.", call. = FALSE)
  }
  n <- sum(m)
  agree <- sum(diag(m))
  chance <- sum(rowSums(m) * colSums(m)) / n

  user <- diag(m) / rowSums(m)
  producer <- diag(m) / colSums(m)
  overall <- agree / n

  full <- rbind(
    cbind(m, Sum = rowSums(m), UA = user),
    Sum = c(colSums(m), n, NA),
    PA = c(producer, NA, overall)
  )
  names(dimnames(full)) <- c("Prediction", "Reference")

  list(
    matrix = full,
    classes = tibble::tibble(
      class = if (is.null(rownames(m))) seq_len(nrow(m)) else rownames(m),
      user = unname(user),
      producer = unname(producer)
    ),
    overall = overall,
    kappa = (agree - chance) / (n - chance)
  )
}

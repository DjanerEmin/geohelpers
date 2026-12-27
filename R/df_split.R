#' Split a data frame into chunks
#'
#' Give either the number of chunks (`n`) or the number of rows in each chunk
#' (`size`).
#'
#' @param df a data frame
#' @param n number of chunks. Their sizes differ by one row at most.
#' @param size rows per chunk. The last chunk can be smaller.
#'
#' @return A list of data frames, in the original row order.
#' @export
#'
#' @examples
#' purrr::map_int(df_split(mtcars, n = 3), nrow)
#' purrr::map_int(df_split(mtcars, size = 10), nrow)
df_split <- function(df, n = NULL, size = NULL) {
  if (is.null(n) == is.null(size)) {
    stop("Give either `n` or `size`.", call. = FALSE)
  }
  nr <- nrow(df)

  if (is.null(size)) {
    group <- sort(rep_len(seq_len(n), nr))
  } else {
    group <- ceiling(seq_len(nr) / size)
  }
  split(df, group)
}

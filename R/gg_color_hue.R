#' Default colours of ggplot2
#'
#' Evenly spaced hues, the same as the default discrete scale in ggplot2.
#'
#' @param n number of colours
#'
#' @return Character vector of hex colours.
#' @export
#'
#' @examples
#' gg_color_hue(3)
gg_color_hue <- function(n) {
  if (n < 1) {
    return(character())
  }
  hue <- seq(15, by = 360 / n, length.out = n)
  grDevices::hcl(h = hue %% 360, c = 100, l = 65)
}

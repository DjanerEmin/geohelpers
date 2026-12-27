#' Read the Sentinel-2 tile from a file name
#'
#' Looks for an MGRS tile such as `T31CDE` or `31CDE`, wherever it is in the
#' file name.
#'
#' @inheritParams path_date
#'
#' @return Character vector with the tiles, always with the leading `T`. `NA`
#'   where no tile is found.
#' @export
#'
#' @examples
#' path_tile(c("S2A_T31CDE_20200131T101010.tif", "31CDE_2020.tif", "dem.tif"))
path_tile <- function(x) {
  pattern <- paste0(
    "(?<![A-Za-z0-9])T?((?:0[1-9]|[1-5]\\d|60)",
    "[C-HJ-NP-X][A-HJ-NP-Z][A-HJ-NP-V])(?![A-Za-z0-9])"
  )
  tile <- stringr::str_match(as.character(fs::path_file(x)), pattern)[, 2]
  ifelse(is.na(tile), NA_character_, paste0("T", tile))
}

#' Read the date from a file name
#'
#' Finds the first date in the file name. It understands `20200131`,
#' `20200131T101010`, `2020-01-31`, `2020_01_31` and `2020.01.31`, so it works
#' for Sentinel-2 products as well as for most other names. Folder names are
#' ignored.
#'
#' @param x character vector of paths, file names or layer names
#' @param datetime return the time as well (UTC)? Names without a time get
#'   midnight.
#'
#' @return A `Date` vector, or `POSIXct` if `datetime = TRUE`. `NA` where no
#'   valid date is found.
#' @export
#'
#' @examples
#' path_date("S2A_T31CDE_20200131T101010_L2A.tif")
#' path_date("S2A_T31CDE_20200131T101010_L2A.tif", datetime = TRUE)
#' path_date(c("ndvi_2020-01-31.tif", "no_date.tif"))
path_date <- function(x, datetime = FALSE) {
  pattern <- paste0(
    "(?<!\\d)((?:19|20)\\d{2})([-_.]?)(0[1-9]|1[0-2])\\2",
    "(0[1-9]|[12]\\d|3[01])(?:T(\\d{6}))?(?!\\d)"
  )
  m <- stringr::str_match(as.character(fs::path_file(x)), pattern)
  day <- ifelse(is.na(m[, 1]), NA, paste0(m[, 2], m[, 4], m[, 5]))

  if (!datetime) {
    return(as.Date(day, format = "%Y%m%d"))
  }
  time <- ifelse(is.na(m[, 6]), "000000", m[, 6])
  as.POSIXct(paste0(day, time), format = "%Y%m%d%H%M%S", tz = "UTC")
}

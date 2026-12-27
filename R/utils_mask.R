# TRUE where a cell belongs to a patch for which `test(count)` is TRUE
patch_test <- function(r, directions, test) {
  check_layers(r, 1)
  patches <- terra::patches(r, directions = directions)
  freq <- terra::freq(patches)
  id <- freq$value[test(freq$count)]
  if (length(id) == 0) {
    return(terra::init(patches, 0) == 1)
  }
  !is.na(terra::match(patches, id))
}

# geohelpers 0.1.0

First version, distilled from older helper functions and analysis scripts.
Rasters are now handled with terra instead of raster.

## Renamed functions

| Old | New |
|---|---|
| `accuracy()` | `accuracy_assessment()` |
| `procentuate()` | `percent_of_total()` |
| `path_exists()`, `path_create()` | `path_create()` |
| `st_gdb_pull()` | `st_read_clip()` |
| `fuzzy_reclass_routine()` | `fuzzy_membership()` |
| `make_roi()` | `st_square()` |
| `perpendicular_profiles()`, `pitagorean()` | `st_perpendicular()` |
| `raster_segmented()`, `segmented_lm()` | `r_breakpoints()`, `fit_breakpoints()` |
| `change_switch()`, `r_difference()` | `r_change()` |
| `my_otsu()` | `otsu()` |
| `max()` for the rows around a maximum | `slice_around_max()` |

Arguments are in snake case, for example `patch_size` instead of `patch.size`.

## Changed results

* `accuracy_assessment()`: the labels of user's and producer's accuracy in the
  matrix were swapped. The overall accuracy is a fraction, not percent.
* `ahp_weights()`: the weights are the main eigenvector divided by its sum. They
  used to be the squared eigenvector, which exaggerates the differences.
* `closest_date()`: one date per target. Ties return the earlier date only.
* `df_split()`: `n` is the number of chunks, as documented. It used to be the
  number of rows per chunk, which is now `size`.
* `fit_breakpoints()`: works with current R versions, where the old check of the
  model class stops with an error. `r_breakpoints()` returns days since
  1970-01-01, so no offset has to be added.
* `fuzzy_membership()`: the shape `"normal"` works, and `"linear"` never exceeds
  1 for negative values.
* `majority()`: keeps the type of the input instead of returning text.
* `path_date()`: also finds dates without a time or with separators, needs no
  underscores around them, and ignores folder names.
* `path_s2()`: the folder must be given. The first and last date are included,
  and an empty result is no error.
* `path_tifs()`: finds `.tif` and `.tiff` in upper and lower case, but no names
  which only end in "tif".
* `profile_slope()`: divides by the real distance. The first 20 values at 1 m
  spacing are 19 m, not 20 m. Profiles without data give `NA`.
* `r_change()`: the difference is `t2 - t1`, so an increase is positive.
* `r_mask_fill()`: also fills holes with exactly `hole_size` cells, as
  documented.
* `r_mask_patches()`: finds the patches itself, keeps the cell values and
  returns the mask if no patch is too small, instead of stopping.
* `r_predict()`: the old function had no name and could not be called. Classes
  are returned with their labels.
* `r_vectorize()`: uses its argument. The old one read a global object.
* `r_vi()`: finds the bands by name, returns one raster and stops if an index is
  unknown. The near infrared band is `NIR1` (layer 7 of the 10-band stack), the
  default used to be layer 8. NBR uses the band at 2.2 um. The old formula used
  the one at 1.6 um, which is now the index NDMI.
* `st_bbox_transform()`: the new box also covers sides which are curved in the
  new CRS.
* `st_perpendicular()`: works for vertical segments, and left and right are
  always seen in the direction of the line. Separate lines are not connected.
* `st_read_kml()`: reads all layers, accepts upper case extensions and does not
  write to the working directory.
* `st_remove_duplicates()`: works for all geometry types and keeps attributes.
* `utm_zone()`: uses WGS 84 (EPSG 4326). It used to transform to EPSG 4236 by
  mistake.

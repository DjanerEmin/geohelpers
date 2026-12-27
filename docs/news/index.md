# Changelog

## geohelpers 0.1.0

First version, distilled from older helper functions and analysis
scripts. Rasters are now handled with terra instead of raster.

### Renamed functions

| Old | New |
|----|----|
| `accuracy()` | [`accuracy_assessment()`](../reference/accuracy_assessment.md) |
| `procentuate()` | [`percent_of_total()`](../reference/percent_of_total.md) |
| `path_exists()`, [`path_create()`](../reference/path_create.md) | [`path_create()`](../reference/path_create.md) |
| `st_gdb_pull()` | [`st_read_clip()`](../reference/st_read_clip.md) |
| `fuzzy_reclass_routine()` | [`fuzzy_membership()`](../reference/fuzzy_membership.md) |
| `make_roi()` | [`st_square()`](../reference/st_square.md) |
| `perpendicular_profiles()`, `pitagorean()` | [`st_perpendicular()`](../reference/st_perpendicular.md) |
| `raster_segmented()`, `segmented_lm()` | [`r_breakpoints()`](../reference/fit_breakpoints.md), [`fit_breakpoints()`](../reference/fit_breakpoints.md) |
| `change_switch()`, `r_difference()` | [`r_change()`](../reference/r_change.md) |
| `my_otsu()` | [`otsu()`](../reference/otsu.md) |
| [`max()`](https://rdrr.io/r/base/Extremes.html) for the rows around a maximum | [`slice_around_max()`](../reference/slice_around_max.md) |

Arguments are in snake case, for example `patch_size` instead of
`patch.size`.

### Changed results

- [`accuracy_assessment()`](../reference/accuracy_assessment.md): the
  labels of user’s and producer’s accuracy in the matrix were swapped.
  The overall accuracy is a fraction, not percent.
- [`ahp_weights()`](../reference/ahp_weights.md): the weights are the
  main eigenvector divided by its sum. They used to be the squared
  eigenvector, which exaggerates the differences.
- [`closest_date()`](../reference/closest_date.md): one date per target.
  Ties return the earlier date only.
- [`df_split()`](../reference/df_split.md): `n` is the number of chunks,
  as documented. It used to be the number of rows per chunk, which is
  now `size`.
- [`fit_breakpoints()`](../reference/fit_breakpoints.md): works with
  current R versions, where the old check of the model class stops with
  an error. [`r_breakpoints()`](../reference/fit_breakpoints.md) returns
  days since 1970-01-01, so no offset has to be added.
- [`fuzzy_membership()`](../reference/fuzzy_membership.md): the shape
  `"normal"` works, and `"linear"` never exceeds 1 for negative values.
- [`majority()`](../reference/majority.md): keeps the type of the input
  instead of returning text.
- [`path_date()`](../reference/path_date.md): also finds dates without a
  time or with separators, needs no underscores around them, and ignores
  folder names.
- [`path_s2()`](../reference/path_s2.md): the folder must be given. The
  first and last date are included, and an empty result is no error.
- [`path_tifs()`](../reference/path_find.md): finds `.tif` and `.tiff`
  in upper and lower case, but no names which only end in “tif”.
- [`profile_slope()`](../reference/profile_slope.md): divides by the
  real distance. The first 20 values at 1 m spacing are 19 m, not 20 m.
  Profiles without data give `NA`.
- [`r_change()`](../reference/r_change.md): the difference is `t2 - t1`,
  so an increase is positive.
- [`r_mask_fill()`](../reference/r_mask.md): also fills holes with
  exactly `hole_size` cells, as documented.
- [`r_mask_patches()`](../reference/r_mask.md): finds the patches
  itself, keeps the cell values and returns the mask if no patch is too
  small, instead of stopping.
- [`r_predict()`](../reference/r_predict.md): the old function had no
  name and could not be called. Classes are returned with their labels.
- [`r_vectorize()`](../reference/r_vectorize.md): uses its argument. The
  old one read a global object.
- [`r_vi()`](../reference/r_vi.md): finds the bands by name, returns one
  raster and stops if an index is unknown. The near infrared band is
  `NIR1` (layer 7 of the 10-band stack), the default used to be layer 8.
  NBR uses the band at 2.2 um. The old formula used the one at 1.6 um,
  which is now the index NDMI.
- [`st_bbox_transform()`](../reference/st_bbox_as_sfc.md): the new box
  also covers sides which are curved in the new CRS.
- [`st_perpendicular()`](../reference/st_perpendicular.md): works for
  vertical segments, and left and right are always seen in the direction
  of the line. Separate lines are not connected.
- [`st_read_kml()`](../reference/st_read_kml.md): reads all layers,
  accepts upper case extensions and does not write to the working
  directory.
- [`st_remove_duplicates()`](../reference/st_remove_duplicates.md):
  works for all geometry types and keeps attributes.
- [`utm_zone()`](../reference/utm_zone.md): uses WGS 84 (EPSG 4326). It
  used to transform to EPSG 4236 by mistake.

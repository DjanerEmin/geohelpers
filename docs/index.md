# geohelpers

Helper functions for remote sensing and spatial analysis in R, built on
[terra](https://cran.r-project.org/package=terra) and
[sf](https://cran.r-project.org/package=sf).

## Installation

From the folder that contains the package:

``` r

devtools::install("geohelpers")
```

## Functions

| Group | Functions |
|----|----|
| Files and dates | [`path_find()`](reference/path_find.md), [`path_tifs()`](reference/path_find.md), [`path_create()`](reference/path_create.md), [`path_decompose()`](reference/path_decompose.md), [`path_compose()`](reference/path_decompose.md), [`path_extract()`](reference/path_extract.md), [`path_insert()`](reference/path_insert.md), [`path_date()`](reference/path_date.md), [`path_tile()`](reference/path_tile.md), [`path_s2()`](reference/path_s2.md), [`closest_date()`](reference/closest_date.md) |
| Spectral indices | [`bandnames()`](reference/bandnames.md), [`r_vi()`](reference/r_vi.md), [`r_dark_subtract()`](reference/r_dark_subtract.md) |
| Masks and classes | [`r_harden()`](reference/r_harden.md), [`r_reclassify_threshold()`](reference/r_reclassify_threshold.md), [`r_reclassify_quantile()`](reference/r_reclassify_threshold.md), [`r_mask_invert()`](reference/r_mask.md), [`r_mask_patches()`](reference/r_mask.md), [`r_mask_fill()`](reference/r_mask.md), [`r_smooth_modal()`](reference/r_smooth_modal.md) |
| Raster tools | [`r_crop()`](reference/r_crop.md), [`r_extract()`](reference/r_extract.md), [`r_vectorize()`](reference/r_vectorize.md), [`r_hasdata_cell()`](reference/r_hasdata_cell.md), [`r_hasdata_layer()`](reference/r_hasdata_cell.md), [`r_sample_training()`](reference/r_sample_training.md), [`r_predict()`](reference/r_predict.md) |
| Change detection | [`r_cva()`](reference/r_cva.md), [`plot_cva()`](reference/plot_cva.md), [`otsu()`](reference/otsu.md), [`r_change()`](reference/r_change.md), [`r_residuals()`](reference/r_residuals.md), [`r_change_reliability()`](reference/r_change_reliability.md) |
| Time series | [`fit_harmonic()`](reference/fit_harmonic.md), [`predict_harmonic()`](reference/fit_harmonic.md), [`r_harmonic()`](reference/r_harmonic.md), [`r_harmonic_predict()`](reference/r_harmonic.md), [`fit_breakpoints()`](reference/fit_breakpoints.md), [`r_breakpoints()`](reference/fit_breakpoints.md), [`r_anomaly()`](reference/r_anomaly.md), [`r_extreme()`](reference/r_anomaly.md) |
| Multi-criteria evaluation | [`fuzzy_membership()`](reference/fuzzy_membership.md), [`ahp_weights()`](reference/ahp_weights.md), [`r_weighted_sum()`](reference/r_weighted_sum.md) |
| Profiles | [`st_perpendicular()`](reference/st_perpendicular.md), [`profile_extract()`](reference/profile_extract.md), [`profile_break()`](reference/profile_break.md), [`profile_slope()`](reference/profile_slope.md), [`slice_around_max()`](reference/slice_around_max.md) |
| Vectors | [`st_read_clip()`](reference/st_read_clip.md), [`st_read_kml()`](reference/st_read_kml.md), [`st_square()`](reference/st_square.md), [`st_bbox_as_sfc()`](reference/st_bbox_as_sfc.md), [`st_bbox_transform()`](reference/st_bbox_as_sfc.md), [`st_crs_equal()`](reference/st_crs_equal.md), [`st_remove_duplicates()`](reference/st_remove_duplicates.md), [`utm_zone()`](reference/utm_zone.md) |
| Statistics and other | [`accuracy_assessment()`](reference/accuracy_assessment.md), [`majority()`](reference/majority.md), [`percent_of_total()`](reference/percent_of_total.md), [`df_split()`](reference/df_split.md), [`gg_color_hue()`](reference/gg_color_hue.md) |

## Vignettes

| Topic | Vignette |
|----|----|
| Overview and conventions | [`vignette("geohelpers")`](articles/geohelpers.md) |
| Files, dates and tiles | [`vignette("files-and-dates")`](articles/files-and-dates.md) |
| Spectral indices and masks | [`vignette("indices-and-masks")`](articles/indices-and-masks.md) |
| Classification and accuracy | [`vignette("classification")`](articles/classification.md) |
| Change detection | [`vignette("change-detection")`](articles/change-detection.md) |
| Time series | [`vignette("time-series")`](articles/time-series.md) |
| Multi-criteria evaluation | [`vignette("multi-criteria")`](articles/multi-criteria.md) |
| Profiles along lines | [`vignette("profiles")`](articles/profiles.md) |
| Working with vectors | [`vignette("vectors")`](articles/vectors.md) |

## Website

[`pkgdown::build_site()`](https://pkgdown.r-lib.org/reference/build_site.html)
builds the website into `docs/`. Open `docs/index.html` to read it.

## Conventions

- Raster functions take a `SpatRaster`, a file name or an old `Raster*`
  object and return a `SpatRaster`.
- To write a result to disk, pass the arguments of
  [`terra::writeRaster()`](https://rspatial.github.io/terra/reference/writeRaster.html),
  for example `filename = "ndvi.tif", overwrite = TRUE`.
- No function has a default data folder. Paths are always given by the
  user.

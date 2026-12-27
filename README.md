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
|---|---|
| Files and dates | `path_find()`, `path_tifs()`, `path_create()`, `path_decompose()`, `path_compose()`, `path_extract()`, `path_insert()`, `path_date()`, `path_tile()`, `path_s2()`, `closest_date()` |
| Spectral indices | `bandnames()`, `r_vi()`, `r_dark_subtract()` |
| Masks and classes | `r_harden()`, `r_reclassify_threshold()`, `r_reclassify_quantile()`, `r_mask_invert()`, `r_mask_patches()`, `r_mask_fill()`, `r_smooth_modal()` |
| Raster tools | `r_crop()`, `r_extract()`, `r_vectorize()`, `r_hasdata_cell()`, `r_hasdata_layer()`, `r_sample_training()`, `r_predict()` |
| Change detection | `r_cva()`, `plot_cva()`, `otsu()`, `r_change()`, `r_residuals()`, `r_change_reliability()` |
| Time series | `fit_harmonic()`, `predict_harmonic()`, `r_harmonic()`, `r_harmonic_predict()`, `fit_breakpoints()`, `r_breakpoints()`, `r_anomaly()`, `r_extreme()` |
| Multi-criteria evaluation | `fuzzy_membership()`, `ahp_weights()`, `r_weighted_sum()` |
| Profiles | `st_perpendicular()`, `profile_extract()`, `profile_break()`, `profile_slope()`, `slice_around_max()` |
| Vectors | `st_read_clip()`, `st_read_kml()`, `st_square()`, `st_bbox_as_sfc()`, `st_bbox_transform()`, `st_crs_equal()`, `st_remove_duplicates()`, `utm_zone()` |
| Statistics and other | `accuracy_assessment()`, `majority()`, `percent_of_total()`, `df_split()`, `gg_color_hue()` |

## Vignettes

| Topic | Vignette |
|---|---|
| Overview and conventions | `vignette("geohelpers")` |
| Files, dates and tiles | `vignette("files-and-dates")` |
| Spectral indices and masks | `vignette("indices-and-masks")` |
| Classification and accuracy | `vignette("classification")` |
| Change detection | `vignette("change-detection")` |
| Time series | `vignette("time-series")` |
| Multi-criteria evaluation | `vignette("multi-criteria")` |
| Profiles along lines | `vignette("profiles")` |
| Working with vectors | `vignette("vectors")` |

## Website

`pkgdown::build_site()` builds the website into `docs/`. Open `docs/index.html`
to read it.

## Conventions

* Raster functions take a `SpatRaster`, a file name or an old `Raster*` object
  and return a `SpatRaster`.
* To write a result to disk, pass the arguments of `terra::writeRaster()`, for
  example `filename = "ndvi.tif", overwrite = TRUE`.
* No function has a default data folder. Paths are always given by the user.

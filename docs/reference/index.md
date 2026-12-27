# Package index

## Files and dates

Find files, read dates and tiles from their names, build new names.

- [`path_find()`](path_find.md) [`path_tifs()`](path_find.md) : Find
  files recursively
- [`path_create()`](path_create.md) : Create folders
- [`path_decompose()`](path_decompose.md)
  [`path_compose()`](path_decompose.md) : Split a path into its parts
  and put it together again
- [`path_extract()`](path_extract.md) : Extract one part of a file name
- [`path_insert()`](path_insert.md) : Insert a string into a file name
- [`path_date()`](path_date.md) : Read the date from a file name
- [`path_tile()`](path_tile.md) : Read the Sentinel-2 tile from a file
  name
- [`path_s2()`](path_s2.md) : Find Sentinel-2 files by tile and date
- [`closest_date()`](closest_date.md) : Find the closest date

## Spectral indices

- [`bandnames()`](bandnames.md) : Band names
- [`r_vi()`](r_vi.md) : Spectral indices
- [`r_dark_subtract()`](r_dark_subtract.md) : Dark object subtraction

## Masks and classes

Turn values into classes and clean up the result.

- [`r_harden()`](r_harden.md) : Turn a continuous raster into a mask
- [`r_reclassify_threshold()`](r_reclassify_threshold.md)
  [`r_reclassify_quantile()`](r_reclassify_threshold.md) : Reclassify by
  thresholds
- [`r_mask_invert()`](r_mask.md) [`r_mask_patches()`](r_mask.md)
  [`r_mask_fill()`](r_mask.md) : Clean up a mask
- [`r_smooth_modal()`](r_smooth_modal.md) : Smooth a classification

## Raster tools

- [`r_crop()`](r_crop.md) : Crop to an area of interest
- [`r_extract()`](r_extract.md) : Extract cell values together with the
  attributes
- [`r_vectorize()`](r_vectorize.md) : Convert a classified raster to
  polygons
- [`r_hasdata_cell()`](r_hasdata_cell.md)
  [`r_hasdata_layer()`](r_hasdata_cell.md) : Which cells or layers have
  data?

## Classification and accuracy

- [`r_sample_training()`](r_sample_training.md) : Training data for a
  classification
- [`r_predict()`](r_predict.md) : Apply a model to a raster
- [`accuracy_assessment()`](accuracy_assessment.md) : Accuracy
  assessment

## Change detection

Compare images of two or three dates.

- [`r_change()`](r_change.md) : Change between two rasters
- [`r_residuals()`](r_residuals.md) : Residuals of a linear model
  between two rasters
- [`r_cva()`](r_cva.md) : Change vector analysis
- [`plot_cva()`](plot_cva.md) : Polar plot of change vectors
- [`otsu()`](otsu.md) : Otsu threshold
- [`r_change_reliability()`](r_change_reliability.md) : Reliability of a
  change over three dates

## Time series

- [`fit_harmonic()`](fit_harmonic.md)
  [`predict_harmonic()`](fit_harmonic.md) : Harmonic regression
- [`r_harmonic()`](r_harmonic.md)
  [`r_harmonic_predict()`](r_harmonic.md) : Harmonic regression for a
  raster time series
- [`fit_breakpoints()`](fit_breakpoints.md)
  [`r_breakpoints()`](fit_breakpoints.md) : Breakpoints in a time series
- [`r_anomaly()`](r_anomaly.md) [`r_extreme()`](r_anomaly.md) :
  Deviation from a reference area

## Multi-criteria evaluation

- [`fuzzy_membership()`](fuzzy_membership.md) : Fuzzy membership
- [`ahp_weights()`](ahp_weights.md) : Weights from pairwise comparisons
- [`r_weighted_sum()`](r_weighted_sum.md) : Weighted sum of factors

## Profiles along lines

- [`st_perpendicular()`](st_perpendicular.md) : Profiles perpendicular
  to a line
- [`profile_extract()`](profile_extract.md) : Raster values along
  profiles
- [`profile_break()`](profile_break.md) : Find the edge in a profile
- [`profile_slope()`](profile_slope.md) : Average slope of a profile
- [`slice_around_max()`](slice_around_max.md) : Rows around the maximum

## Vectors

- [`st_read_clip()`](st_read_clip.md) : Read a layer and clip it to an
  area
- [`st_read_kml()`](st_read_kml.md) : Read a KML or KMZ file
- [`st_square()`](st_square.md) : Square around the centre of some
  features
- [`st_bbox_as_sfc()`](st_bbox_as_sfc.md)
  [`st_bbox_transform()`](st_bbox_as_sfc.md) : Bounding box as polygon
  or in another CRS
- [`st_crs_equal()`](st_crs_equal.md) : Do two objects have the same
  CRS?
- [`st_remove_duplicates()`](st_remove_duplicates.md) : Remove
  duplicated geometries
- [`utm_zone()`](utm_zone.md) : UTM zone

## Other helpers

- [`majority()`](majority.md) : Most frequent value
- [`percent_of_total()`](percent_of_total.md) : Percent of the total
- [`df_split()`](df_split.md) : Split a data frame into chunks
- [`gg_color_hue()`](gg_color_hue.md) : Default colours of ggplot2

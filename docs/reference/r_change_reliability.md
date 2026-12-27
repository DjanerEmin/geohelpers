# Reliability of a change over three dates

Compares the change maps of the periods 1-2, 2-3 and 1-3. A real change
should show up in the long period and in one of the short ones.

## Usage

``` r
r_change_reliability(first, second, total, ...)
```

## Arguments

- first, second:

  change maps (0 and 1) of the periods 1-2 and 2-3

- total:

  change map (0 and 1) of the whole period 1-3

- ...:

  passed to
  [`terra::writeRaster()`](https://rspatial.github.io/terra/reference/writeRaster.html)

## Value

Categorical raster.

## Details

The class is the number of periods in which a change was found:

- 0 - reliable no change

- 1 - doubtful

- 2 - reliable change

- 3 - unreliable change

## See also

[`r_cva()`](r_cva.md) and [`otsu()`](otsu.md) to make the change maps

## Examples

``` r
first <- terra::rast(nrows = 1, ncols = 4, vals = c(0, 1, 1, 1))
second <- terra::rast(nrows = 1, ncols = 4, vals = c(0, 0, 0, 1))
total <- terra::rast(nrows = 1, ncols = 4, vals = c(0, 0, 1, 1))
r_change_reliability(first, second, total)
#> class       : SpatRaster
#> size        : 1, 4, 1  (nrow, ncol, nlyr)
#> resolution  : 90, 180  (x, y)
#> extent      : -180, 180, -90, 90  (xmin, xmax, ymin, ymax)
#> coord. ref. : lon/lat WGS 84 (CRS84) (OGC:CRS84)
#> source(s)   : memory
#> categories  : change
#> name        :             change
#> min value   : reliable no change
#> max value   :  unreliable change
```

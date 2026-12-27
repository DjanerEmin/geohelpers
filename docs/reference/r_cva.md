# Change vector analysis

Describes the change between two dates in the space of two bands (for
example red and near infrared) by its direction and its size.

## Usage

``` r
r_cva(t1, t2, threshold = NULL, tmf = NULL, ...)
```

## Arguments

- t1, t2:

  rasters of the first and the second date, each with the same two bands

- threshold:

  cells with a smaller magnitude are set to `NA`

- tmf:

  alternative to `threshold`: a factor which is multiplied with the
  median of all magnitudes above 0

- ...:

  passed to
  [`terra::writeRaster()`](https://rspatial.github.io/terra/reference/writeRaster.html)

## Value

Raster with the layers `angle` and `magnitude`.

## Details

The angle is in degrees from 0 to 360, clockwise from an increase in the
second band: 0 is an increase in band 2 only, 90 an increase in band 1
only, 180 a decrease in band 2 only and 270 a decrease in band 1 only. A
cell without any change has the magnitude 0 and the angle 0.

## See also

[`plot_cva()`](plot_cva.md), [`otsu()`](otsu.md)

## Examples

``` r
t1 <- terra::rast(nrows = 1, ncols = 2, nlyrs = 2, vals = c(1, 1, 1, 1))
t2 <- terra::rast(nrows = 1, ncols = 2, nlyrs = 2, vals = c(4, 1, 5, 0))
terra::values(r_cva(t1, t2))
#>         angle magnitude
#> [1,]  36.8699         5
#> [2,] 180.0000         1
```

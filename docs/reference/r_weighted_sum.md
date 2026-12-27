# Weighted sum of factors

Combines standardised factors into one score (weighted linear
combination).

## Usage

``` r
r_weighted_sum(r, weights, ...)
```

## Arguments

- r:

  raster with one layer per factor

- weights:

  numeric vector, one weight per layer. A named vector is matched to the
  layers by name, so the order does not matter.

- ...:

  passed to
  [`terra::writeRaster()`](https://rspatial.github.io/terra/reference/writeRaster.html)

## Value

Raster with one layer. Cells with `NA` in any factor are `NA`.

## See also

[`ahp_weights()`](ahp_weights.md),
[`fuzzy_membership()`](fuzzy_membership.md)

## Examples

``` r
r <- terra::rast(nrows = 1, ncols = 2, nlyrs = 2, vals = c(1, 0, 0.5, 1),
                 names = c("slope", "roads"))
terra::values(r_weighted_sum(r, c(roads = 0.75, slope = 0.25)))
#>      score
#> [1,] 0.625
#> [2,] 0.750
```

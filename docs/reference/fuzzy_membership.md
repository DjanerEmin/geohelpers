# Fuzzy membership

Rescales a factor to a score between 0 and 1.

## Usage

``` r
fuzzy_membership(
  x,
  shape = c("trapezoid", "triangular", "linear", "normal"),
  breaks,
  ...
)
```

## Arguments

- x:

  numeric vector or raster

- shape:

  shape of the function

- breaks:

  corners of the function in increasing order, see details

- ...:

  passed to
  [`terra::writeRaster()`](https://rspatial.github.io/terra/reference/writeRaster.html)
  if `x` is a raster

## Value

Same type as `x`, with values between 0 and 1.

## Details

`breaks` depends on the shape:

- `"trapezoid"`: four corners, 0 up to the first, 1 between the second
  and the third, 0 from the fourth

- `"triangular"`: three corners, 1 at the second

- `"linear"`: two values, 1 up to the first and 0 from the second. With
  a single value the first one is 0.

- `"normal"`: mean and standard deviation

## Examples

``` r
fuzzy_membership(0:8, "trapezoid", breaks = c(1, 3, 5, 7))
#> [1] 0.0 0.0 0.5 1.0 1.0 1.0 0.5 0.0 0.0

# weights for the months, highest in summer
fuzzy_membership(1:12, "trapezoid", breaks = c(2.5, 5.5, 7.5, 10.5))
#>  [1] 0.0000000 0.0000000 0.1666667 0.5000000 0.8333333 1.0000000 1.0000000
#>  [8] 0.8333333 0.5000000 0.1666667 0.0000000 0.0000000

# steep slopes are not suitable
fuzzy_membership(c(0, 5, 10, 30), "linear", breaks = 20)
#> [1] 1.00 0.75 0.50 0.00
```

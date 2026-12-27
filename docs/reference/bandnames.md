# Band names

Common band orders, ready to use with `names(r) <-`.

## Usage

``` r
bandnames(x = c("s2", "rgb", "rgbnir"), lower = FALSE)
```

## Arguments

- x:

  `"s2"` for a 10-band Sentinel-2 stack (B2, B3, B4, B5, B6, B7, B8,
  B8A, B11, B12), `"rgb"` or `"rgbnir"`

- lower:

  return lower case names?

## Value

Character vector.

## Examples

``` r
bandnames()
#>  [1] "B"     "G"     "R"     "RE1"   "RE2"   "RE3"   "NIR1"  "NIR2"  "SWIR1"
#> [10] "SWIR2"
bandnames("rgbnir", lower = TRUE)
#> [1] "r"   "g"   "b"   "nir"
```

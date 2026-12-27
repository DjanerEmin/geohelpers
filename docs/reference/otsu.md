# Otsu threshold

Finds the threshold which separates the values best into two groups
(largest variance between the groups), for example change and no change.

## Usage

``` r
otsu(x, levels = 256)
```

## Arguments

- x:

  numeric vector or a raster

- levels:

  number of histogram bins

## Value

The threshold. Values up to it belong to the lower group, so it can be
passed on to [`r_reclassify_threshold()`](r_reclassify_threshold.md) or
[`r_harden()`](r_harden.md).

## References

Otsu, N. (1979). A threshold selection method from gray-level
histograms. IEEE Transactions on Systems, Man, and Cybernetics, 9(1),
62-66.

## Examples

``` r
otsu(c(1, 2, 1, 2, 9, 10, 9, 10))
#> [1] 5.5
```

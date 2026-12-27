# Average slope of a profile

Slope between the start of the profile and one or more distances.

## Usage

``` r
profile_slope(z, distance, to)
```

## Arguments

- z:

  elevations along the profile, `NA`s are ignored

- distance:

  distance of each elevation from the start

- to:

  distance(s) from the start up to which the slope is calculated

## Value

Slope in percent, positive if the profile rises. `NA` if the profile is
shorter than `to` or has no elevations there.

## Examples

``` r
profile_slope(z = c(0, 1, 2, 2), distance = c(0, 10, 20, 30), to = c(20, 30))
#> [1] 10.000000  6.666667
```

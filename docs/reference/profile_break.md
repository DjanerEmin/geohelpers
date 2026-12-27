# Find the edge in a profile

Smooths the profile with a spline and returns the distance with the
strongest curvature. By default this is the most convex place, where a
slope flattens out at the top, such as the upper edge of a river bank.

## Usage

``` r
profile_break(
  z,
  distance = seq_along(z),
  type = c("convex", "concave"),
  df = 12
)
```

## Arguments

- z:

  elevations along the profile, `NA`s are ignored

- distance:

  distance of each elevation from the start

- type:

  `"convex"` for the upper edge, `"concave"` for the foot of the slope

- df:

  degrees of freedom of the spline. Lower values smooth more.

## Value

The distance of the edge, `NA` if there are fewer than `df + 1`
elevations.

## Examples

``` r
# flat, then a slope from 10 to 20, then flat
distance <- 0:30
z <- pmin(pmax(distance - 10, 0), 10)
profile_break(z, distance)
#> [1] 19.98
profile_break(z, distance, type = "concave")
#> [1] 10.02
```

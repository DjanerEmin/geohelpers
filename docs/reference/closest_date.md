# Find the closest date

Find the closest date

## Usage

``` r
closest_date(among, to)
```

## Arguments

- among:

  vector of dates to pick from, `NA`s are ignored

- to:

  the target date(s)

## Value

A `Date` vector with one date for each element of `to`. If two dates are
equally close, the earlier one is returned.

## Examples

``` r
dates <- as.Date(c("2010-01-01", "2010-05-01"))
closest_date(dates, to = "2010-01-05")
#> [1] "2010-01-01"
```

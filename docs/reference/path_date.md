# Read the date from a file name

Finds the first date in the file name. It understands `20200131`,
`20200131T101010`, `2020-01-31`, `2020_01_31` and `2020.01.31`, so it
works for Sentinel-2 products as well as for most other names. Folder
names are ignored.

## Usage

``` r
path_date(x, datetime = FALSE)
```

## Arguments

- x:

  character vector of paths, file names or layer names

- datetime:

  return the time as well (UTC)? Names without a time get midnight.

## Value

A `Date` vector, or `POSIXct` if `datetime = TRUE`. `NA` where no valid
date is found.

## Examples

``` r
path_date("S2A_T31CDE_20200131T101010_L2A.tif")
#> [1] "2020-01-31"
path_date("S2A_T31CDE_20200131T101010_L2A.tif", datetime = TRUE)
#> [1] "2020-01-31 10:10:10 UTC"
path_date(c("ndvi_2020-01-31.tif", "no_date.tif"))
#> [1] "2020-01-31" NA          
```

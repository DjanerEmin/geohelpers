# Split a data frame into chunks

Give either the number of chunks (`n`) or the number of rows in each
chunk (`size`).

## Usage

``` r
df_split(df, n = NULL, size = NULL)
```

## Arguments

- df:

  a data frame

- n:

  number of chunks. Their sizes differ by one row at most.

- size:

  rows per chunk. The last chunk can be smaller.

## Value

A list of data frames, in the original row order.

## Examples

``` r
purrr::map_int(df_split(mtcars, n = 3), nrow)
#>  1  2  3 
#> 11 11 10 
purrr::map_int(df_split(mtcars, size = 10), nrow)
#>  1  2  3  4 
#> 10 10 10  2 
```

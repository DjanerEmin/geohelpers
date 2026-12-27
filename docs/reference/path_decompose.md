# Split a path into its parts and put it together again

Split a path into its parts and put it together again

## Usage

``` r
path_decompose(x)

path_compose(x)
```

## Arguments

- x:

  for `path_decompose()` a character vector of paths, for
  `path_compose()` a data frame with the columns `dir`, `name` and `ext`

## Value

`path_decompose()` returns a tibble with the columns `dir`, `name` and
`ext`, `path_compose()` a character vector.

## Examples

``` r
x <- path_decompose(c("foo/bar.tif", "long/path/baz.txt"))
x
#> # A tibble: 2 × 3
#>   dir       name  ext  
#>   <chr>     <chr> <chr>
#> 1 foo       bar   tif  
#> 2 long/path baz   txt  

x$dir <- "out"
path_compose(x)
#> [1] "out/bar.tif" "out/baz.txt"
```

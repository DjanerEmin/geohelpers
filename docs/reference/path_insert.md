# Insert a string into a file name

Insert a string into a file name

## Usage

``` r
path_insert(x, string, pos = Inf, sep = "_")
```

## Arguments

- x:

  character vector of paths

- string:

  string to insert

- pos:

  the string is inserted *after* this part of the name. `0` puts it
  first, a number larger than the number of parts puts it last.

- sep:

  separator, taken literally

## Value

Character vector of paths.

## Examples

``` r
path_insert("path/file_name.tif", "foo", 1)
#> [1] "path/file_foo_name.tif"
path_insert("path/file_name.tif", "foo", 0)
#> [1] "path/foo_file_name.tif"
path_insert("path/file_name.tif", "foo", Inf)
#> [1] "path/file_name_foo.tif"
```

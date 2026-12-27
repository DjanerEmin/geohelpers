# Find files recursively

`path_find()` searches all subfolders and does not fail if access to one
of them is denied. `path_tifs()` is a shorthand for GeoTIFF files.

## Usage

``` r
path_find(path = ".", regexp = NULL, ...)

path_tifs(path = ".", pattern = NULL, negate = FALSE)
```

## Arguments

- path:

  folder to search in

- regexp:

  regular expression the full path has to match

- ...:

  further arguments to
  [`fs::dir_ls()`](https://fs.r-lib.org/reference/dir_ls.html)

- pattern:

  optional regular expression to filter the tifs further

- negate:

  keep the tifs which do *not* match `pattern`

## Value

Character vector of paths (`fs_path`).

## Examples

``` r
folder <- fs::file_temp("tifs")
path_create(c("a", "b"), folder)
fs::file_create(fs::path(folder, c("a/x_ndvi.tif", "b/y_dswi.tif", "b/y.txt")))

path_find(folder, regexp = "txt$") |> fs::path_file()
#> [1] "y.txt"
path_tifs(folder) |> fs::path_file()
#> [1] "x_ndvi.tif" "y_dswi.tif"
path_tifs(folder, "ndvi") |> fs::path_file()
#> [1] "x_ndvi.tif"
path_tifs(folder, "ndvi", negate = TRUE) |> fs::path_file()
#> [1] "y_dswi.tif"
```

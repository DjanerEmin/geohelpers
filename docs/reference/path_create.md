# Create folders

Creates the folders (and their parents) if they do not exist and returns
their paths, so it can be used while building a file name.

## Usage

``` r
path_create(folder, path = ".")
```

## Arguments

- folder:

  names of the folders to create

- path:

  parent folder

## Value

The paths, invisibly.

## Examples

``` r
out <- path_create("ndvi", fs::file_temp("project"))
unname(fs::dir_exists(out))
#> [1] TRUE
```

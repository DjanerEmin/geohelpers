# Read the Sentinel-2 tile from a file name

Looks for an MGRS tile such as `T31CDE` or `31CDE`, wherever it is in
the file name.

## Usage

``` r
path_tile(x)
```

## Arguments

- x:

  character vector of paths, file names or layer names

## Value

Character vector with the tiles, always with the leading `T`. `NA` where
no tile is found.

## Examples

``` r
path_tile(c("S2A_T31CDE_20200131T101010.tif", "31CDE_2020.tif", "dem.tif"))
#> [1] "T31CDE" "T31CDE" NA      
```

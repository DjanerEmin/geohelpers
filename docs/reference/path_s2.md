# Find Sentinel-2 files by tile and date

Searches a folder with Sentinel-2 rasters and filters them by the tile
and the date in the file name.

## Usage

``` r
path_s2(path, tile = NULL, from = NULL, to = NULL)
```

## Arguments

- path:

  folder to search in, including its subfolders

- tile:

  character vector of tiles, with or without the leading `T`. `NULL`
  keeps all tiles.

- from, to:

  first and last date (both included), as `Date` or `"yyyy-mm-dd"`.
  `NULL` means no limit.

## Value

Character vector of paths, sorted by date. Empty if nothing matches.

## Details

To search by location, intersect your area with a layer of the tile
polygons first and pass the tile names on.

## Examples

``` r
folder <- path_create("s2", fs::file_temp())
fs::file_create(fs::path(folder, c(
  "S2A_T31CDE_20200131T101010.tif",
  "S2A_T31CDE_20200630T101010.tif",
  "S2A_T33CDE_20200630T101010.tif"
)))
path_s2(folder, tile = "31CDE", from = "2020-06-01") |> fs::path_file()
#> [1] "S2A_T31CDE_20200630T101010.tif"
```

# Files, dates and tiles

``` r

library(geohelpers)
```

Satellite images often carry their tile and date only in the file name.
The `path_*` functions read them from there and help to build the names
of the results.

## An example folder

Some empty files in a temporary folder, named like Sentinel-2 products:

``` r

folder <- path_create("images", fs::file_temp("example"))
path_create(c("2020", "2021"), folder)

fs::file_create(fs::path(folder, c(
  "2020/S2A_T31CDE_20200115T101010_L2A.tif",
  "2020/S2A_T31CDE_20200704T101010_L2A.tif",
  "2020/S2A_T33CDE_20200704T101010_L2A.tif",
  "2021/S2B_T31CDE_20210702T101010_L2A.tif",
  "2021/readme.txt"
)))
```

[`path_create()`](../reference/path_create.md) makes the folders if they
do not exist yet and returns their paths.

## Find files

[`path_find()`](../reference/path_find.md) searches all subfolders.
[`path_tifs()`](../reference/path_find.md) is the shorthand for
GeoTIFFs, with an optional second filter.

``` r

path_find(folder, regexp = "txt$") |> fs::path_file()
#> [1] "readme.txt"
path_tifs(folder, "S2B") |> fs::path_file()
#> [1] "S2B_T31CDE_20210702T101010_L2A.tif"
```

[`path_s2()`](../reference/path_s2.md) filters by tile and date. Both
dates are included, and the result is sorted by date.

``` r

path_s2(folder, tile = "31CDE", from = "2020-06-01", to = "2021-12-31") |>
  fs::path_file()
#> [1] "S2A_T31CDE_20200704T101010_L2A.tif" "S2B_T31CDE_20210702T101010_L2A.tif"
```

## Read dates and tiles

``` r

files <- path_tifs(folder)

overview <- tibble::tibble(
  file = as.character(fs::path_file(files)),
  sensor = path_extract(files, pos = 1),
  tile = path_tile(files),
  date = path_date(files)
)
overview
#> # A tibble: 4 × 4
#>   file                               sensor tile   date      
#>   <chr>                              <chr>  <chr>  <date>    
#> 1 S2A_T31CDE_20200115T101010_L2A.tif S2A    T31CDE 2020-01-15
#> 2 S2A_T31CDE_20200704T101010_L2A.tif S2A    T31CDE 2020-07-04
#> 3 S2A_T33CDE_20200704T101010_L2A.tif S2A    T33CDE 2020-07-04
#> 4 S2B_T31CDE_20210702T101010_L2A.tif S2B    T31CDE 2021-07-02
```

[`path_date()`](../reference/path_date.md) understands several ways to
write a date and returns `NA` if there is none:

``` r

path_date(c("ndvi_2020-01-31.tif", "20200131_ndvi.tif", "dem.tif"))
#> [1] "2020-01-31" "2020-01-31" NA
path_date("S2A_T31CDE_20200115T101010_L2A.tif", datetime = TRUE)
#> [1] "2020-01-15 10:10:10 UTC"
```

Which image is the closest to a field visit?

``` r

closest_date(overview$date, to = c("2020-08-01", "2021-05-15"))
#> [1] "2020-07-04" "2021-07-02"
```

## Build names for the results

[`path_insert()`](../reference/path_insert.md) adds a part to the name.
`pos` is the part after which it is inserted.

``` r

x <- "images/S2A_T31CDE_20200704.tif"
path_insert(x, "ndvi")
#> [1] "images/S2A_T31CDE_20200704_ndvi.tif"
path_insert(x, "ndvi", pos = 1)
#> [1] "images/S2A_ndvi_T31CDE_20200704.tif"
```

For larger changes, take the path apart and put it together again:

``` r

parts <- path_decompose(x)
parts
#> # A tibble: 1 × 3
#>   dir    name                ext  
#>   <chr>  <chr>               <chr>
#> 1 images S2A_T31CDE_20200704 tif

parts$dir <- "results"
parts$ext <- "png"
path_compose(parts)
#> [1] "results/S2A_T31CDE_20200704.png"
```

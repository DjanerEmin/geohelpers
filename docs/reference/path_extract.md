# Extract one part of a file name

Splits the file name (without folder and extension) at `sep` and returns
the part at position `pos`.

## Usage

``` r
path_extract(x, pos = 1, sep = "_")
```

## Arguments

- x:

  character vector of paths or file names

- pos:

  position of the part

- sep:

  separator, a regular expression

## Value

Character vector, `NA` where a name has fewer than `pos` parts.

## Examples

``` r
path_extract("path/to/S2A_T31CDE_20200101T101010_L2A.tif", pos = 2)
#> [1] "T31CDE"
```

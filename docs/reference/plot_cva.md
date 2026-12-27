# Polar plot of change vectors

Polar plot of change vectors

## Usage

``` r
plot_cva(x, colour = NULL)
```

## Arguments

- x:

  raster from [`r_cva()`](r_cva.md), or a data frame with the columns
  `angle` and `magnitude`

- colour:

  optional name of a column with classes, shown by colour and (up to six
  classes) shape

## Value

A ggplot object. Add
[`ggplot2::facet_wrap()`](https://ggplot2.tidyverse.org/reference/facet_wrap.html)
to compare periods.

## Examples

``` r
x <- data.frame(angle = c(10, 100, 200), magnitude = 1:3, change = c("a", "a", "b"))
plot_cva(x, colour = "change")
```

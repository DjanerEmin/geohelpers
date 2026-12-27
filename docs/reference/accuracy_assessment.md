# Accuracy assessment

Overall, user's and producer's accuracy and Cohen's kappa from an error
matrix.

## Usage

``` r
accuracy_assessment(table)
```

## Arguments

- table:

  square error matrix with the prediction in the rows and the reference
  (truth) in the columns, as from `table(prediction, reference)` or
  [`terra::crosstab()`](https://rspatial.github.io/terra/reference/crosstab.html)

## Value

A list with

- `matrix`: the error matrix with sums, user's accuracy (`UA`, by row)
  and producer's accuracy (`PA`, by column)

- `classes`: tibble with `class`, `user` and `producer`

- `overall`: overall accuracy

- `kappa`: Cohen's kappa

All accuracies are fractions between 0 and 1.

## Examples

``` r
prediction <- c("forest", "forest", "water", "water", "water")
reference <- c("forest", "water", "water", "water", "water")
accuracy_assessment(table(prediction, reference))
#> $matrix
#>           Reference
#> Prediction forest water Sum  UA
#>     forest      1  1.00   2 0.5
#>     water       0  3.00   3 1.0
#>     Sum         1  4.00   5  NA
#>     PA          1  0.75  NA 0.8
#> 
#> $classes
#> # A tibble: 2 × 3
#>   class   user producer
#>   <chr>  <dbl>    <dbl>
#> 1 forest   0.5     1   
#> 2 water    1       0.75
#> 
#> $overall
#> [1] 0.8
#> 
#> $kappa
#> [1] 0.5454545
#> 
```

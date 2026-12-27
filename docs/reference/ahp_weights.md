# Weights from pairwise comparisons

Analytic hierarchy process (AHP): turns a matrix of pairwise comparisons
into weights, using the main eigenvector.

## Usage

``` r
ahp_weights(x)
```

## Arguments

- x:

  square matrix. `x[i, j]` tells how much more important factor `i` is
  than factor `j` (1 to 9), and `x[j, i]` is `1 / x[i, j]`.

## Value

A list with

- `weights`: the weights, with sum 1 and the names of `x`

- `consistency`: the consistency ratio. Above 0.1 the comparisons
  contradict each other and should be revised. `NA` for more than 10
  factors.

## References

Saaty, T. L. (1980). The Analytic Hierarchy Process. McGraw-Hill.

## See also

[`r_weighted_sum()`](r_weighted_sum.md)

## Examples

``` r
x <- matrix(c(1, 1 / 2, 1 / 4, 2, 1, 1 / 2, 4, 2, 1), 3)
dimnames(x) <- rep(list(c("slope", "roads", "landcover")), 2)
ahp_weights(x)
#> $weights
#>     slope     roads landcover 
#> 0.5714286 0.2857143 0.1428571 
#> 
#> $consistency
#> [1] 0
#> 
```

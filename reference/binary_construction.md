# Convert Likert scores to binary variable

Convert Likert scores to binary variable

## Usage

``` r
binary_construction(data, cutoff, ddf = TRUE)
```

## Arguments

- data:

  The `data.frame` containing likert scores

- cutoff:

  The cut off score for the conversion. \#' Typically should be around
  the median likert score.

- ddf:

  Optional which indicate if the data.frame contains more than one
  column. Defaults to TRUE, i.e., more than one.

## Value

A `vector` or a `data.frame`.

## Examples

``` r
Likert <- c("Tertiary", "Secondary", "Primary", "Adult/In service",
"Vocational/Skills acquisition", "Qur'anic", "None")
Score <- c(5, 4, 3, 2, 2, 2, 0)
biny <- likert_conversion(states_education, Likert, 7, Score, "t")
binary_construction(biny, 3, ddf = TRUE)
#> # A tibble: 160 × 8
#>    state01 state02 state03 state04 state05 state06 state07 state08
#>      <dbl>   <dbl>   <dbl>   <dbl>   <dbl>   <dbl>   <dbl>   <dbl>
#>  1       1       1       1       1       1       1       1       1
#>  2       0       1       1       1       1       1       1       1
#>  3       0       1       1       1       0       1       0       1
#>  4       1       1       1       1       1       1       1       1
#>  5       1       1       1       1       1       1       1       1
#>  6       1       1       0       1       1       1       0       1
#>  7       0       1       1       0       1       0       1       1
#>  8       1       1       1       1       0       1       0       1
#>  9       0       1       1       1       0       1       1       1
#> 10       1       1       1       1       1       0       1       1
#> # ℹ 150 more rows
binary_construction(biny$state06, 3, ddf = FALSE)
#>   [1] 1 1 1 1 1 1 0 1 1 0 0 0 1 1 1 0 0 1 1 1 0 0 0 1 1 1 1 1 1 1 1 1 1 1 1 0 1
#>  [38] 1 1 1 1 0 0 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
#>  [75] 1 1 1 1 1 1 1 1 1 1 0 1 1 1 1 0 1 1 0 1 1 1 1 1 1 1 0 1 1 1 0 1 0 1 1 1 1
#> [112] 1 1 1 1 1 1 0 1 1 1 1 1 1 1 0 1 1 1 1 0 1 1 1 1 1 1 1 1 1 1 1 0 1 0 1 0 1
#> [149] 1 1 1 1 0 1 1 1 1 1 1 1
```

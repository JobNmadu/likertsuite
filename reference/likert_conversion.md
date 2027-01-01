# Convert Likert text items to scores

Convert Likert text items to scores

## Usage

``` r
likert_conversion(data, Likert, number = 5, Score = NULL, ddk = TRUE)
```

## Arguments

- data:

  data.frame of likert items to be converted to scores

- Likert:

  A vector of likert items.

- number:

  Number indicating length of likert scores to be produced. The maximum
  length is 9.

- Score:

  Optional vector of likert scores corresponding to the likert items.
  This is useful were multiple items are converted to the same score. If
  not given, it takes the same length as `number`.

- ddk:

  Optional, indicating whether data.frame has one or many columns.
  Defaults to TRUE, i.e., one column.

## Value

A `vector` or a `data.frame`.

## Examples

``` r
Likert <- c("Tertiary", "Secondary", "Primary", "Adult/In service",
 "Vocational/Skills acquisition", "Qur'anic", "None")
Score <- c(5, 4, 3, 2, 2, 2, 0)
likert_conversion(states_education, Likert, 7, Score, "t")
#> # A tibble: 160 × 8
#>    state01 state02 state03 state04 state05 state06 state07 state08
#>      <dbl>   <dbl>   <dbl>   <dbl>   <dbl>   <dbl>   <dbl>   <dbl>
#>  1       4       5       5       5       3       4       4       5
#>  2       0       4       4       4       3       4       3       5
#>  3       0       4       4       4       0       3       0       5
#>  4       4       5       3       4       3       4       4       5
#>  5       5       4       5       4       4       4       4       5
#>  6       4       5       0       3       4       5       0       4
#>  7       0       5       4       0       4       2       3       4
#>  8       4       5       5       4       0       4       0       5
#>  9       2       5       5       4       0       4       3       4
#> 10       4       4       4       4       3       2       4       5
#> # ℹ 150 more rows
likert_conversion(states_education$state01, Likert, 7, Score)
#>   [1] 4 0 0 4 5 4 0 4 2 4 4 5 5 0 5 4 5 5 2 3 5 4 4 2 2 4 2 5 3 5 5 5 5 5 2 3 5
#>  [38] 2 4 2 2 5 5 5 0 5 0 3 2 5 5 5 4 0 4 5 4 4 4 4 4 5 4 4 5 3 4 3 3 5 4 4 5 4
#>  [75] 4 4 5 4 3 2 4 5 5 4 0 4 3 2 0 4 4 5 3 0 2 4 0 4 3 4 5 5 4 5 4 4 4 3 3 5 5
#> [112] 5 5 5 0 5 0 5 5 5 5 4 5 5 4 5 5 5 5 3 5 5 5 4 3 5 5 5 2 5 4 5 5 5 5 5 5 4
#> [149] 4 5 5 5 3 5 3 4 5 5 5 4

Likert <- c("Tertiary", "Secondary", "Primary", "Adult/In service", "None")
Score <- c(5, 4, 3, 2, 0)
likert_conversion(states_education, Likert, 5, Score, "t")
#> # A tibble: 160 × 8
#>    state01 state02 state03 state04 state05 state06 state07 state08
#>      <dbl>   <dbl>   <dbl>   <dbl>   <dbl>   <dbl>   <dbl>   <dbl>
#>  1       4       5       5       5       3       4       4       5
#>  2       0       4       4       4       3       4       3       5
#>  3       0       4       4       4       0       3       0       5
#>  4       4       5       3       4       3       4       4       5
#>  5       5       4       5       4       4       4       4       5
#>  6       4       5       0       3       4       5       0       4
#>  7       0       5       4       0       4       0       3       4
#>  8       4       5       5       4       0       4       0       5
#>  9       0       5       5       4       0       4       3       4
#> 10       4       4       4       4       3       2       4       5
#> # ℹ 150 more rows
likert_conversion(states_education$state01, Likert, 5, Score)
#>   [1] 4 0 0 4 5 4 0 4 0 4 4 5 5 0 5 4 5 5 0 3 5 4 4 0 0 4 0 5 3 5 5 5 5 5 0 3 5
#>  [38] 0 4 0 2 5 5 5 0 5 0 3 2 5 5 5 4 0 4 5 4 4 4 4 4 5 4 4 5 3 4 3 3 5 4 4 5 4
#>  [75] 4 4 5 4 3 0 4 5 5 4 0 4 3 0 0 4 4 5 3 0 2 4 0 4 3 4 5 5 4 5 4 4 4 3 3 5 5
#> [112] 5 5 5 0 5 0 5 5 5 5 4 5 5 4 5 5 5 5 3 5 5 5 4 3 5 5 5 0 5 4 5 5 5 5 5 5 4
#> [149] 4 5 5 5 3 5 3 4 5 5 5 4

Likert <- c("Tertiary", "Secondary", "None")
Score <- c(5, 4, 0)
likert_conversion(states_education, Likert, 3, Score, "t")
#> # A tibble: 160 × 8
#>    state01 state02 state03 state04 state05 state06 state07 state08
#>      <dbl>   <dbl>   <dbl>   <dbl>   <dbl>   <dbl>   <dbl>   <dbl>
#>  1       4       5       5       5       0       4       4       5
#>  2       0       4       4       4       0       4       0       5
#>  3       0       4       4       4       0       0       0       5
#>  4       4       5       0       4       0       4       4       5
#>  5       5       4       5       4       4       4       4       5
#>  6       4       5       0       0       4       5       0       4
#>  7       0       5       4       0       4       0       0       4
#>  8       4       5       5       4       0       4       0       5
#>  9       0       5       5       4       0       4       0       4
#> 10       4       4       4       4       0       0       4       5
#> # ℹ 150 more rows
likert_conversion(states_education$state01, Likert, 3, Score)
#>   [1] 4 0 0 4 5 4 0 4 0 4 4 5 5 0 5 4 5 5 0 0 5 4 4 0 0 4 0 5 0 5 5 5 5 5 0 0 5
#>  [38] 0 4 0 0 5 5 5 0 5 0 0 0 5 5 5 4 0 4 5 4 4 4 4 4 5 4 4 5 0 4 0 0 5 4 4 5 4
#>  [75] 4 4 5 4 0 0 4 5 5 4 0 4 0 0 0 4 4 5 0 0 0 4 0 4 0 4 5 5 4 5 4 4 4 0 0 5 5
#> [112] 5 5 5 0 5 0 5 5 5 5 4 5 5 4 5 5 5 5 0 5 5 5 4 0 5 5 5 0 5 4 5 5 5 5 5 5 4
#> [149] 4 5 5 5 0 5 0 4 5 5 5 4
```

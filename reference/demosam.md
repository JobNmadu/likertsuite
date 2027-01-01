# Cross-sectional data

Small, demo dataset that comes from a cross-sectional national data.

## Usage

``` r
data(demosam)
```

## Format

An object of class `"data.frame"`

- Primary:

  )

- Secondary:

  )

## References

This demo dataset is extracted a project for the likertsiute package.

## Examples

``` r

data(demosam)
str(demosam)
#> spc_tbl_ [151 × 2] (S3: spec_tbl_df/tbl_df/tbl/data.frame)
#>  $ Primary  : num [1:151] 4 4 4 4 5 6 7 2 4 4 ...
#>  $ Secondary: num [1:151] 1 1 1 1 3 1 1 1 1 1 ...
#>  - attr(*, "spec")=List of 3
#>   ..$ cols   :List of 2
#>   .. ..$ Primary  : list()
#>   .. .. ..- attr(*, "class")= chr [1:2] "collector_double" "collector"
#>   .. ..$ Secondary: list()
#>   .. .. ..- attr(*, "class")= chr [1:2] "collector_double" "collector"
#>   ..$ default: list()
#>   .. ..- attr(*, "class")= chr [1:2] "collector_guess" "collector"
#>   ..$ delim  : chr ","
#>   ..- attr(*, "class")= chr "col_spec"
#>  - attr(*, "problems")=<pointer: (nil)> 
```

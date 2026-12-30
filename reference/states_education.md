# Cross-sectional data for some states in Nigeria

Small, data set that comes from a cross-sectional national data
collected for a project in Nigeria. It provide information on
educational attainment from the states. The names of the states are not
mentioned for the sake of confidentiality covering the collection
process. The data is used to illustrate the use of the package.

## Usage

``` r
data(states_education)
```

## Format

An object of class `"data.frame"`

- state01:

  )

- state02:

  )

- state03:

  )

- state04:

  )

- state05:

  )

- state06:

  )

- state07:

  )

- state08:

  )

## References

This data set was extracted from a project data in Nigeria for the
likertsiute package.

## Examples

``` r

data(states_education)
str(states_education)
#> tibble [160 × 8] (S3: tbl_df/tbl/data.frame)
#>  $ state01: chr [1:160] "Secondary" "None" "None" "Secondary" ...
#>  $ state02: chr [1:160] "Tertiary" "Secondary" "Secondary" "Tertiary" ...
#>  $ state03: chr [1:160] "Tertiary" "Secondary" "Secondary" "Primary" ...
#>  $ state04: chr [1:160] "Tertiary" "Secondary" "Secondary" "Secondary" ...
#>  $ state05: chr [1:160] "Primary" "Primary" "None" "Primary" ...
#>  $ state06: chr [1:160] "Secondary" "Secondary" "Primary" "Secondary" ...
#>  $ state07: chr [1:160] "Secondary" "Primary" "None" "Secondary" ...
#>  $ state08: chr [1:160] "Tertiary" "Tertiary" "Tertiary" "Tertiary" ...
```

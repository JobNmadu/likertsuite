# Cross-sectional data for some states in Nigeria

Small, data set that comes from a cross-sectional national data
collected for a project in Nigeria. It provide information on monthly
incomes from the states. The names of the states are not mentioned for
the sake of confidentiality covering the collection process. The data is
used to illustrate the use of the package.

## Usage

``` r
data(states_income)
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

data(states_income)
Dyn4cast::quicksummary(states_income, 1)
#> $Summary
#>          state01 state02 state03 state04 state05 state06 state07 state08
#> Mean     1.4e+05 1.7e+05 2.4e+05 2.8e+04 12000.0 6.2e+04 1.5e+04   51000
#> SD       5.7e+05 6.8e+05 2.4e+05 5.3e+04 12000.0 6.2e+04 2.6e+04  110000
#> SE.Mean  4.5e+04 5.4e+04 1.9e+04 4.2e+03   930.0 4.9e+03 2.0e+03    8900
#> Min      2.5e+03 6.1e+02 4.5e+03 1.9e+03  4800.0 3.3e+03 5.2e+03    1000
#> Q1       1.9e+04 2.5e+03 1.0e+05 8.8e+03  7700.0 2.0e+04 8.8e+03   10000
#> Median   3.5e+04 9.4e+03 1.4e+05 1.0e+04 10000.0 4.4e+04 1.0e+04   20000
#> Q3       7.2e+04 5.9e+04 2.8e+05 1.2e+04 10000.0 7.5e+04 1.2e+04   50000
#> Max      5.9e+06 6.7e+06 1.3e+06 3.2e+05 74000.0 4.1e+05 2.8e+05  960000
#> IQR      5.3e+04 5.6e+04 1.7e+05 3.4e+03  2500.0 5.4e+04 3.4e+03   40000
#> Skewness 8.5e+00 7.2e+00 2.0e+00 3.8e+00     3.7 2.3e+00 8.2e+00       6
#> Kurtosis 7.4e+01 5.8e+01 3.5e+00 1.4e+01    13.0 6.8e+00 7.6e+01      40
#> Nobs     1.6e+02 1.6e+02 1.6e+02 1.6e+02   160.0 1.6e+02 1.6e+02     160
#> 
#> $Means
#>            state01 state02 state03 state04 state05 state06 state07 state08
#> Arithmetic  140000  170000  240000   28000   12000   62000   15000   51000
#> Geometric    38000   14000  160000   14000   10000   41000   11000   20000
#> Quadratic   590000  700000  340000   60000   17000   87000   30000  120000
#> Harmonic     20000    3800  100000   11000    9500   26000   10000    7800
#> Cubic            1       1       1       1       1       1       1       1
#> Nobs           160     160     160     160     160     160     160     160
#> 
```

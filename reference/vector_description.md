# Description or distribution of Likert-type data

Description or distribution of Likert-type data

## Usage

``` r
vector_description(
  data,
  dataname = NULL,
  nature = NULL,
  nature_cut = NULL,
  nat_num = NULL,
  nat_fre = FALSE
)
```

## Arguments

- data:

  Data to be described

- dataname:

  Optional vector "name" for the data, if not given defaults to
  **Variable**.

- nature:

  Optional indicator if data is `discrete or continuous`. Defaults to
  NULL i.e. `discrete`. Any `string` indicate `continuous`.

- nature_cut:

  Number of `frequency class` required. Defaults to NULL but must be
  provided if `nature` is not NULL.

- nat_num:

  Optional indicator if data is `text or numeric`. Defaults to NULL i.e.
  `numeric`. Any `string` indicate `text`.

- nat_fre:

  Optional indicator if data already has `Freq` column. Defaults to NULL
  i.e. `Freq` column is present. Any `string` indicate otherwise, i.e.,
  `compute frequency column`.

## Value

A `data.frame`.

## Examples

``` r
vector_description(states_education, nat_num = "t")
#>    Variable Adult.In.service  None Primary Qur.anic Secondary Tertiary
#> 1   state01                3    13      17        1        47       69
#> 2   state02                0     0      21        1       127       11
#> 3   state03                0    10       8        0        72       70
#> 4   state04                0    21      19        0       118        2
#> 5   state05                0    55      40        0        65        0
#> 6   state06                1     1       3       16        47       84
#> 7   state07                0    31      37        0        91        1
#> 8   state08                0     0       2       26        48       84
#> 9     Total                4   131     147       44       615      321
#> 10        %             0.31 10.23   11.48     3.44     48.05    25.08
#>    Vocational.Skills.acquisition Total
#> 1                             10   160
#> 2                              0   160
#> 3                              0   160
#> 4                              0   160
#> 5                              0   160
#> 6                              8   160
#> 7                              0   160
#> 8                              0   160
#> 9                             18  1280
#> 10                          1.41   100
vector_description(states_education$state04, nat_fre = "t")
#>     Variable Frequency      % Rank
#> 3  Secondary       118  73.75    1
#> 1       None        21  13.12    2
#> 2    Primary        19  11.88    3
#> 4   Tertiary         2   1.25    4
#> 11     Total       160 100.00     
ddf <- data.frame(table(states_education$state07))
vector_description(ddf)
#>     Variable Frequency      % Rank
#> 3  Secondary        91  56.88    1
#> 2    Primary        37  23.12    2
#> 1       None        31  19.38    3
#> 4   Tertiary         1   0.62    4
#> 11     Total       160 100.00     
vector_description(states_income, nature = "t", nature_cut = 10)
#>       Class internal Frequency      %  Rank
#> 1     -6080 - 669000      1250  97.66     1
#> 2   669000 - 1340000        24   1.88     2
#> 3  1340000 - 2010000         1   0.08     3
#> 4  2010000 - 2680000         1   0.08     4
#> 6  3340000 - 4010000         1   0.08     5
#> 7  4010000 - 4680000         1   0.08     6
#> 9  5350000 - 6020000         1   0.08     7
#> 10 6020000 - 6690000         1   0.08     8
#> 5  2680000 - 3340000         0      0     9
#> 8  4680000 - 5350000         0      0    10
#> 11             Total      1280 100.02      
#> 12              Mean                  90242
vector_description(states_income$state06, nature = "t", nature_cut = 10)
#>     Class internal Frequency     %  Rank
#> 1     2940 - 44000        86 53.75     1
#> 2    44000 - 84700        38 23.75     2
#> 3   84700 - 125000        16    10     3
#> 5  166000 - 207000         9  5.62     4
#> 4  125000 - 166000         5  3.12     5
#> 6  207000 - 247000         3  1.88     6
#> 7  247000 - 288000         2  1.25     7
#> 10 370000 - 411000         1  0.62     8
#> 8  288000 - 329000         0     0     9
#> 9  329000 - 370000         0     0    10
#> 11           Total       160 99.99      
#> 12            Mean                 61853
Likert <- c("Tertiary", "Secondary", "Primary", "Adult/In service",
"Vocational/Skills acquisition", "Qur'anic", "None")
Score <- c(5, 4, 3, 2, 2, 2, 0)
biny <- likert_conversion(states_education, Likert, 7, Score, "t")
vector_description(biny, nat_fre = "t")
#>   Variable Freq     % Rank
#> 8  state08  670 14.45    1
#> 6  state06  667 14.38    2
#> 3  state03  662 14.27    3
#> 2  state02  628 13.54    4
#> 1  state01  612  13.2    5
#> 4  state04  539 11.62    6
#> 7  state07  480 10.35    7
#> 5  state05  380  8.19    8
#> 9    Total 4638   100     
```

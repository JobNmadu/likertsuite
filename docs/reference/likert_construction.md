# Convert numeric data to likert items.

Convert numeric data to likert items.

## Usage

``` r
likert_construction(data, Likerts, Sign = NULL, Break = NULL, df1 = "one")
```

## Arguments

- data:

  `data.frame` of numeric data to be constructed to likert items

- Likerts:

  Vector of likert items for the construction

- Sign:

  Optional, vector of logic operators to be used for the construction in
  the case of **double** numeric data. Must be the same length as the
  `Likerts`.

- Break:

  Optional, vector of numeric breaks to be used for the construction in
  the case of **double** numeric data. Must be the same length as the
  `Likerts` and must be given if `Sign` is not **NULL**.

- df1:

  Optional, indicating whether data.frame has `one` or `many` columns.
  Defaults to **one column**,otherwise **many** .

## Value

A `vector` or a `data.frame`.

## Examples

``` r
Break <- c(55900, 111000, 167000, 222000, 278000, 333000, 389000,
 444000, 500000)
Sign <- c("<=", "<=", "<=", "<=", "<=", "<=", "<=", "<=", ">")
Likerts <- c("Lowest", "Low", "Upper low", "Lower middle", "Middle",
"Upper middle", "Lower high", "High", "Upper high")
likert_construction(states_income$state01, Likerts = Likerts, Sign = Sign,
   Break = Break)
#>           Score      Likerty
#> 1      7685.010       Lowest
#> 2     12185.010       Lowest
#> 3     20185.010       Lowest
#> 4    341851.843   Lower high
#> 5    191851.843 Lower middle
#> 6    104351.760          Low
#> 7     20185.010       Lowest
#> 8     20185.010       Lowest
#> 9     21185.010       Lowest
#> 10   102685.060          Low
#> 11    17685.060       Lowest
#> 12   125185.110    Upper low
#> 13    20185.010       Lowest
#> 14    12185.010       Lowest
#> 15   175185.135 Lower middle
#> 16     6851.677       Lowest
#> 17   187685.093 Lower middle
#> 18    96018.427          Low
#> 19    51613.581       Lowest
#> 20  1353518.343   Upper high
#> 21   158518.510    Upper low
#> 22    35185.010       Lowest
#> 23   132185.010    Upper low
#> 24    96548.646          Low
#> 25    20185.010       Lowest
#> 26    10185.010       Lowest
#> 27    46851.677       Lowest
#> 28   287685.073 Upper middle
#> 29    15185.010       Lowest
#> 30   816851.843   Upper high
#> 31  5875185.010   Upper high
#> 32   231435.135       Middle
#> 33   175185.510 Lower middle
#> 34    10220.010       Lowest
#> 35   333185.110   Lower high
#> 36   156851.843    Upper low
#> 37    71614.010          Low
#> 38    20185.010       Lowest
#> 39   121018.427    Upper low
#> 40    51185.110       Lowest
#> 41    91851.843          Low
#> 42    58519.510          Low
#> 43    28042.224       Lowest
#> 44    58585.177          Low
#> 45  4010185.010   Upper high
#> 46    20251.677       Lowest
#> 47   110185.010          Low
#> 48    20185.010       Lowest
#> 49    10185.010       Lowest
#> 50   500185.010   Upper high
#> 51    20851.677       Lowest
#> 52    42912.283       Lowest
#> 53   371851.677   Lower high
#> 54    73518.343          Low
#> 55     8747.510       Lowest
#> 56    12185.010       Lowest
#> 57    60185.010          Low
#> 58    60185.010          Low
#> 59    20185.010       Lowest
#> 60    20185.010       Lowest
#> 61    14768.385       Lowest
#> 62    35185.110       Lowest
#> 63    43935.135       Lowest
#> 64    81435.135          Low
#> 65   108518.510          Low
#> 66    34800.433       Lowest
#> 67    20185.010       Lowest
#> 68    46613.653       Lowest
#> 69    22060.072       Lowest
#> 70    58518.510          Low
#> 71    15185.010       Lowest
#> 72    15185.010       Lowest
#> 73    60185.010          Low
#> 74    60185.010          Low
#> 75    43935.135       Lowest
#> 76   490185.010   Upper high
#> 77    10185.010       Lowest
#> 78     8756.439       Lowest
#> 79    18935.031       Lowest
#> 80     3518.343       Lowest
#> 81    20185.010       Lowest
#> 82   166851.677    Upper low
#> 83   122685.010    Upper low
#> 84    20185.010       Lowest
#> 85    26655.628       Lowest
#> 86    60185.010          Low
#> 87     3042.153       Lowest
#> 88    21851.710       Lowest
#> 89    27962.788       Lowest
#> 90    19629.510       Lowest
#> 91     3518.343       Lowest
#> 92    12185.010       Lowest
#> 93    16851.677       Lowest
#> 94     2492.702       Lowest
#> 95    33518.343       Lowest
#> 96     6851.677       Lowest
#> 97    29351.760       Lowest
#> 98    90185.110          Low
#> 99   112685.135    Upper low
#> 100   69470.796          Low
#> 101  105185.177          Low
#> 102  125185.010    Upper low
#> 103  175185.510 Lower middle
#> 104   60185.010          Low
#> 105   30185.010       Lowest
#> 106   20185.010       Lowest
#> 107    3126.186       Lowest
#> 108    6851.677       Lowest
#> 109    3935.010       Lowest
#> 110   60185.010          Low
#> 111    6851.677       Lowest
#> 112   29351.760       Lowest
#> 113   25185.081       Lowest
#> 114    7685.160       Lowest
#> 115    4031.164       Lowest
#> 116  175185.510 Lower middle
#> 117    6851.677       Lowest
#> 118   43518.343       Lowest
#> 119   32685.010       Lowest
#> 120   51613.581       Lowest
#> 121   60185.010          Low
#> 122   60185.010          Low
#> 123   26185.010       Lowest
#> 124   53185.110       Lowest
#> 125   20185.010       Lowest
#> 126   10185.010       Lowest
#> 127   95185.110          Low
#> 128   15185.010       Lowest
#> 129   87685.260          Low
#> 130   30185.010       Lowest
#> 131   60185.010          Low
#> 132   20185.010       Lowest
#> 133   60185.010          Low
#> 134   15185.010       Lowest
#> 135   50185.010       Lowest
#> 136   29073.899       Lowest
#> 137   29073.899       Lowest
#> 138   60185.010          Low
#> 139    5185.010       Lowest
#> 140   17685.060       Lowest
#> 141   22060.072       Lowest
#> 142   60185.010          Low
#> 143   60185.010          Low
#> 144   60185.010          Low
#> 145   43935.135       Lowest
#> 146   50185.010       Lowest
#> 147  175185.510 Lower middle
#> 148   15185.010       Lowest
#> 149   60185.010          Low
#> 150   20185.010       Lowest
#> 151   15185.010       Lowest
#> 152   60185.010          Low
#> 153    6185.010       Lowest
#> 154   20185.010       Lowest
#> 155   12185.010       Lowest
#> 156   10185.010       Lowest
#> 157   60185.010          Low
#> 158   20185.010       Lowest
#> 159   60185.010          Low
#> 160   60185.010          Low

likert_construction(states_income, Likerts = Likerts, Sign = Sign,
   Break = Break, df1 = "many")
#> # A tibble: 160 × 8
#>    state01      state02    state03      state04 state05 state06  state07 state08
#>    <chr>        <chr>      <chr>        <chr>   <chr>   <chr>    <chr>   <chr>  
#>  1 Lowest       Upper high Low          Lowest  Lowest  Low      Lowest  Upper …
#>  2 Lowest       Lowest     Upper high   Lowest  Lowest  Low      Lowest  Low    
#>  3 Lowest       Lowest     Lowest       Lowest  Lowest  Lowest   Lowest  Upper …
#>  4 Lower high   Upper high Lower middle Low     Lowest  Low      Lowest  Lowest 
#>  5 Lower middle Lowest     Lowest       Lowest  Lowest  Low      Lowest  Lowest 
#>  6 Low          Lowest     Lowest       Lowest  Lowest  Low      Lowest  Lowest 
#>  7 Lowest       Lowest     Low          Lowest  Lowest  Lower m… Lowest  Lowest 
#>  8 Lowest       Lowest     Upper low    Lowest  Lowest  Low      Lowest  Lowest 
#>  9 Lowest       Upper high Upper low    Lowest  Lowest  Low      Lowest  Lowest 
#> 10 Low          Lowest     Low          Low     Lowest  Lowest   Lowest  Upper …
#> # ℹ 150 more rows
```

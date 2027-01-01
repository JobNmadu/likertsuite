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

Likerts <- c("Lowest", "Low", "Upper low", "Lower middle", "Middle",
"Upper middle", "Lower high", "High", "Upper high")

likert_construction(demosam$Primary, Likerts = Likerts)
#>   [1] "Low"          "Low"          "Low"          "Low"          "Lowest"      
#>   [6] NA             NA             "Lower middle" "Low"          "Low"         
#>  [11] "Low"          "Low"          NA             "Low"          NA            
#>  [16] "Low"          "Low"          "Lower middle" "Low"          "Low"         
#>  [21] NA             "Low"          NA             NA             "Low"         
#>  [26] NA             "Low"          "Lower middle" "Low"          NA            
#>  [31] NA             "Low"          NA             NA             NA            
#>  [36] "Low"          "Low"          NA             NA             "Low"         
#>  [41] "Low"          "Low"          "Lower middle" "Low"          "Low"         
#>  [46] "Low"          "Low"          "Low"          "Low"          "Low"         
#>  [51] NA             NA             "Low"          NA             NA            
#>  [56] NA             NA             "Middle"       "Low"          NA            
#>  [61] NA             NA             NA             NA             NA            
#>  [66] "Low"          NA             "Upper low"    "Low"          "Low"         
#>  [71] "Low"          "Low"          "Low"          "Low"          NA            
#>  [76] NA             NA             NA             "Upper low"    NA            
#>  [81] NA             NA             NA             NA             "Low"         
#>  [86] "Low"          "Low"          "Low"          "Low"          "Low"         
#>  [91] "Low"          "Low"          "Low"          "Low"          "Low"         
#>  [96] "Low"          "Low"          "Low"          "Low"          NA            
#> [101] NA             "Low"          NA             NA             "Low"         
#> [106] NA             "Low"          "Low"          "Low"          NA            
#> [111] NA             "Low"          "Low"          "Low"          "Low"         
#> [116] "Low"          "Low"          "Low"          "Low"          NA            
#> [121] "Low"          NA             NA             "Low"          "Low"         
#> [126] "Middle"       NA             "Low"          "Low"          "Upper low"   
#> [131] NA             "Lower middle" NA             "Low"          "Low"         
#> [136] "Low"          "Low"          NA             "Lowest"       "Upper low"   
#> [141] NA             "Upper low"    "Low"          "Low"          "Low"         
#> [146] "Low"          "Low"          "Lowest"       "Lower middle" "Low"         
#> [151] "Lower middle"

Likerts <- c("Low", "Upper low", "Lower middle", "Middle",
             "Upper middle", "Lower high", "High")

likert_construction(demosam$Primary, Likerts = Likerts)
#>   [1] "Upper low"    "Upper low"    "Upper low"    "Upper low"    "Low"         
#>   [6] NA             NA             "Middle"       "Upper low"    "Upper low"   
#>  [11] "Upper low"    "Upper low"    NA             "Upper low"    NA            
#>  [16] "Upper low"    "Upper low"    "Middle"       "Upper low"    "Upper low"   
#>  [21] NA             "Upper low"    NA             NA             "Upper low"   
#>  [26] NA             "Upper low"    "Middle"       "Upper low"    NA            
#>  [31] NA             "Upper low"    NA             NA             NA            
#>  [36] "Upper low"    "Upper low"    NA             NA             "Upper low"   
#>  [41] "Upper low"    "Upper low"    "Middle"       "Upper low"    "Upper low"   
#>  [46] "Upper low"    "Upper low"    "Upper low"    "Upper low"    "Upper low"   
#>  [51] NA             NA             "Upper low"    NA             NA            
#>  [56] NA             NA             "Upper middle" "Upper low"    NA            
#>  [61] NA             NA             NA             NA             NA            
#>  [66] "Upper low"    NA             "Lower middle" "Upper low"    "Upper low"   
#>  [71] "Upper low"    "Upper low"    "Upper low"    "Upper low"    NA            
#>  [76] NA             NA             NA             "Lower middle" NA            
#>  [81] NA             NA             NA             NA             "Upper low"   
#>  [86] "Upper low"    "Upper low"    "Upper low"    "Upper low"    "Upper low"   
#>  [91] "Upper low"    "Upper low"    "Upper low"    "Upper low"    "Upper low"   
#>  [96] "Upper low"    "Upper low"    "Upper low"    "Upper low"    NA            
#> [101] NA             "Upper low"    NA             NA             "Upper low"   
#> [106] NA             "Upper low"    "Upper low"    "Upper low"    NA            
#> [111] NA             "Upper low"    "Upper low"    "Upper low"    "Upper low"   
#> [116] "Upper low"    "Upper low"    "Upper low"    "Upper low"    NA            
#> [121] "Upper low"    NA             NA             "Upper low"    "Upper low"   
#> [126] "Upper middle" NA             "Upper low"    "Upper low"    "Lower middle"
#> [131] NA             "Middle"       NA             "Upper low"    "Upper low"   
#> [136] "Upper low"    "Upper low"    NA             "Low"          "Lower middle"
#> [141] NA             "Lower middle" "Upper low"    "Upper low"    "Upper low"   
#> [146] "Upper low"    "Upper low"    "Low"          "Middle"       "Upper low"   
#> [151] "Middle"      

Likerts <- c("Low", "Middle", "Upper middle", "Lower high", "High")

likert_construction(demosam$Primary, Likerts = Likerts)
#>   [1] "Middle"       "Middle"       "Middle"       "Middle"       "Low"         
#>   [6] NA             NA             "Lower high"   "Middle"       "Middle"      
#>  [11] "Middle"       "Middle"       NA             "Middle"       NA            
#>  [16] "Middle"       "Middle"       "Lower high"   "Middle"       "Middle"      
#>  [21] NA             "Middle"       NA             NA             "Middle"      
#>  [26] NA             "Middle"       "Lower high"   "Middle"       NA            
#>  [31] NA             "Middle"       NA             NA             NA            
#>  [36] "Middle"       "Middle"       NA             NA             "Middle"      
#>  [41] "Middle"       "Middle"       "Lower high"   "Middle"       "Middle"      
#>  [46] "Middle"       "Middle"       "Middle"       "Middle"       "Middle"      
#>  [51] NA             NA             "Middle"       NA             NA            
#>  [56] NA             NA             "High"         "Middle"       NA            
#>  [61] NA             NA             NA             NA             NA            
#>  [66] "Middle"       NA             "Upper middle" "Middle"       "Middle"      
#>  [71] "Middle"       "Middle"       "Middle"       "Middle"       NA            
#>  [76] NA             NA             NA             "Upper middle" NA            
#>  [81] NA             NA             NA             NA             "Middle"      
#>  [86] "Middle"       "Middle"       "Middle"       "Middle"       "Middle"      
#>  [91] "Middle"       "Middle"       "Middle"       "Middle"       "Middle"      
#>  [96] "Middle"       "Middle"       "Middle"       "Middle"       NA            
#> [101] NA             "Middle"       NA             NA             "Middle"      
#> [106] NA             "Middle"       "Middle"       "Middle"       NA            
#> [111] NA             "Middle"       "Middle"       "Middle"       "Middle"      
#> [116] "Middle"       "Middle"       "Middle"       "Middle"       NA            
#> [121] "Middle"       NA             NA             "Middle"       "Middle"      
#> [126] "High"         NA             "Middle"       "Middle"       "Upper middle"
#> [131] NA             "Lower high"   NA             "Middle"       "Middle"      
#> [136] "Middle"       "Middle"       NA             "Low"          "Upper middle"
#> [141] NA             "Upper middle" "Middle"       "Middle"       "Middle"      
#> [146] "Middle"       "Middle"       "Low"          "Lower high"   "Middle"      
#> [151] "Lower high"  

Likerts <- c("Lowest", "Low", "Upper low", "Lower middle", "Middle",
             "Upper middle", "Lower high", "High", "Upper high")

likert_construction(demosam, Likerts = Likerts, df1 = "many")
#>          name        Score
#> 1     Primary          Low
#> 2   Secondary       Middle
#> 3     Primary          Low
#> 4   Secondary       Middle
#> 5     Primary          Low
#> 6   Secondary       Middle
#> 7     Primary          Low
#> 8   Secondary       Middle
#> 9     Primary       Lowest
#> 10  Secondary    Upper low
#> 11    Primary         <NA>
#> 12  Secondary       Middle
#> 13    Primary         <NA>
#> 14  Secondary       Middle
#> 15    Primary Lower middle
#> 16  Secondary       Middle
#> 17    Primary          Low
#> 18  Secondary       Middle
#> 19    Primary          Low
#> 20  Secondary       Middle
#> 21    Primary          Low
#> 22  Secondary       Middle
#> 23    Primary          Low
#> 24  Secondary       Middle
#> 25    Primary         <NA>
#> 26  Secondary       Middle
#> 27    Primary          Low
#> 28  Secondary       Middle
#> 29    Primary         <NA>
#> 30  Secondary       Middle
#> 31    Primary          Low
#> 32  Secondary       Middle
#> 33    Primary          Low
#> 34  Secondary       Middle
#> 35    Primary Lower middle
#> 36  Secondary       Middle
#> 37    Primary          Low
#> 38  Secondary       Middle
#> 39    Primary          Low
#> 40  Secondary       Middle
#> 41    Primary         <NA>
#> 42  Secondary       Middle
#> 43    Primary          Low
#> 44  Secondary       Middle
#> 45    Primary         <NA>
#> 46  Secondary       Middle
#> 47    Primary         <NA>
#> 48  Secondary       Middle
#> 49    Primary          Low
#> 50  Secondary       Middle
#> 51    Primary         <NA>
#> 52  Secondary       Middle
#> 53    Primary          Low
#> 54  Secondary       Middle
#> 55    Primary Lower middle
#> 56  Secondary       Middle
#> 57    Primary          Low
#> 58  Secondary       Middle
#> 59    Primary         <NA>
#> 60  Secondary       Middle
#> 61    Primary         <NA>
#> 62  Secondary Lower middle
#> 63    Primary          Low
#> 64  Secondary       Middle
#> 65    Primary         <NA>
#> 66  Secondary       Middle
#> 67    Primary         <NA>
#> 68  Secondary       Middle
#> 69    Primary         <NA>
#> 70  Secondary       Middle
#> 71    Primary          Low
#> 72  Secondary       Middle
#> 73    Primary          Low
#> 74  Secondary    Upper low
#> 75    Primary         <NA>
#> 76  Secondary       Middle
#> 77    Primary         <NA>
#> 78  Secondary Lower middle
#> 79    Primary          Low
#> 80  Secondary       Middle
#> 81    Primary          Low
#> 82  Secondary       Middle
#> 83    Primary          Low
#> 84  Secondary       Middle
#> 85    Primary Lower middle
#> 86  Secondary       Middle
#> 87    Primary          Low
#> 88  Secondary       Middle
#> 89    Primary          Low
#> 90  Secondary       Middle
#> 91    Primary          Low
#> 92  Secondary       Middle
#> 93    Primary          Low
#> 94  Secondary       Middle
#> 95    Primary          Low
#> 96  Secondary       Middle
#> 97    Primary          Low
#> 98  Secondary       Middle
#> 99    Primary          Low
#> 100 Secondary       Middle
#> 101   Primary         <NA>
#> 102 Secondary       Middle
#> 103   Primary         <NA>
#> 104 Secondary       Middle
#> 105   Primary          Low
#> 106 Secondary       Middle
#> 107   Primary         <NA>
#> 108 Secondary       Middle
#> 109   Primary         <NA>
#> 110 Secondary       Middle
#> 111   Primary         <NA>
#> 112 Secondary       Middle
#> 113   Primary         <NA>
#> 114 Secondary       Middle
#> 115   Primary       Middle
#> 116 Secondary       Middle
#> 117   Primary          Low
#> 118 Secondary       Middle
#> 119   Primary         <NA>
#> 120 Secondary       Middle
#> 121   Primary         <NA>
#> 122 Secondary       Middle
#> 123   Primary         <NA>
#> 124 Secondary       Middle
#> 125   Primary         <NA>
#> 126 Secondary       Middle
#> 127   Primary         <NA>
#> 128 Secondary       Middle
#> 129   Primary         <NA>
#> 130 Secondary       Middle
#> 131   Primary          Low
#> 132 Secondary Lower middle
#> 133   Primary         <NA>
#> 134 Secondary       Middle
#> 135   Primary    Upper low
#> 136 Secondary       Middle
#> 137   Primary          Low
#> 138 Secondary Lower middle
#> 139   Primary          Low
#> 140 Secondary       Middle
#> 141   Primary          Low
#> 142 Secondary       Middle
#> 143   Primary          Low
#> 144 Secondary       Middle
#> 145   Primary          Low
#> 146 Secondary       Middle
#> 147   Primary          Low
#> 148 Secondary       Middle
#> 149   Primary         <NA>
#> 150 Secondary       Middle
#> 151   Primary         <NA>
#> 152 Secondary       Middle
#> 153   Primary         <NA>
#> 154 Secondary       Middle
#> 155   Primary         <NA>
#> 156 Secondary       Middle
#> 157   Primary    Upper low
#> 158 Secondary       Middle
#> 159   Primary         <NA>
#> 160 Secondary Lower middle
#> 161   Primary         <NA>
#> 162 Secondary       Middle
#> 163   Primary         <NA>
#> 164 Secondary       Middle
#> 165   Primary         <NA>
#> 166 Secondary       Middle
#> 167   Primary         <NA>
#> 168 Secondary       Middle
#> 169   Primary          Low
#> 170 Secondary       Middle
#> 171   Primary          Low
#> 172 Secondary       Middle
#> 173   Primary          Low
#> 174 Secondary Lower middle
#> 175   Primary          Low
#> 176 Secondary       Middle
#> 177   Primary          Low
#> 178 Secondary       Middle
#> 179   Primary          Low
#> 180 Secondary       Middle
#> 181   Primary          Low
#> 182 Secondary       Middle
#> 183   Primary          Low
#> 184 Secondary       Middle
#> 185   Primary          Low
#> 186 Secondary       Middle
#> 187   Primary          Low
#> 188 Secondary       Middle
#> 189   Primary          Low
#> 190 Secondary       Middle
#> 191   Primary          Low
#> 192 Secondary       Middle
#> 193   Primary          Low
#> 194 Secondary Lower middle
#> 195   Primary          Low
#> 196 Secondary       Middle
#> 197   Primary          Low
#> 198 Secondary       Middle
#> 199   Primary         <NA>
#> 200 Secondary       Middle
#> 201   Primary         <NA>
#> 202 Secondary       Middle
#> 203   Primary          Low
#> 204 Secondary       Middle
#> 205   Primary         <NA>
#> 206 Secondary       Middle
#> 207   Primary         <NA>
#> 208 Secondary       Middle
#> 209   Primary          Low
#> 210 Secondary       Middle
#> 211   Primary         <NA>
#> 212 Secondary Lower middle
#> 213   Primary          Low
#> 214 Secondary       Middle
#> 215   Primary          Low
#> 216 Secondary       Middle
#> 217   Primary          Low
#> 218 Secondary       Middle
#> 219   Primary         <NA>
#> 220 Secondary       Middle
#> 221   Primary         <NA>
#> 222 Secondary Lower middle
#> 223   Primary          Low
#> 224 Secondary       Middle
#> 225   Primary          Low
#> 226 Secondary       Middle
#> 227   Primary          Low
#> 228 Secondary       Middle
#> 229   Primary          Low
#> 230 Secondary       Middle
#> 231   Primary          Low
#> 232 Secondary       Middle
#> 233   Primary          Low
#> 234 Secondary       Middle
#> 235   Primary          Low
#> 236 Secondary Lower middle
#> 237   Primary          Low
#> 238 Secondary       Middle
#> 239   Primary         <NA>
#> 240 Secondary       Middle
#> 241   Primary          Low
#> 242 Secondary       Middle
#> 243   Primary         <NA>
#> 244 Secondary       Middle
#> 245   Primary         <NA>
#> 246 Secondary Lower middle
#> 247   Primary          Low
#> 248 Secondary       Middle
#> 249   Primary          Low
#> 250 Secondary       Middle
#> 251   Primary       Middle
#> 252 Secondary       Middle
#> 253   Primary         <NA>
#> 254 Secondary Lower middle
#> 255   Primary          Low
#> 256 Secondary       Middle
#> 257   Primary          Low
#> 258 Secondary       Middle
#> 259   Primary    Upper low
#> 260 Secondary       Middle
#> 261   Primary         <NA>
#> 262 Secondary       Middle
#> 263   Primary Lower middle
#> 264 Secondary Lower middle
#> 265   Primary         <NA>
#> 266 Secondary       Middle
#> 267   Primary          Low
#> 268 Secondary       Middle
#> 269   Primary          Low
#> 270 Secondary       Middle
#> 271   Primary          Low
#> 272 Secondary       Middle
#> 273   Primary          Low
#> 274 Secondary       Middle
#> 275   Primary         <NA>
#> 276 Secondary       Middle
#> 277   Primary       Lowest
#> 278 Secondary       Middle
#> 279   Primary    Upper low
#> 280 Secondary       Middle
#> 281   Primary         <NA>
#> 282 Secondary Lower middle
#> 283   Primary    Upper low
#> 284 Secondary    Upper low
#> 285   Primary          Low
#> 286 Secondary       Middle
#> 287   Primary          Low
#> 288 Secondary       Middle
#> 289   Primary          Low
#> 290 Secondary       Middle
#> 291   Primary          Low
#> 292 Secondary       Middle
#> 293   Primary          Low
#> 294 Secondary       Middle
#> 295   Primary       Lowest
#> 296 Secondary Lower middle
#> 297   Primary Lower middle
#> 298 Secondary Lower middle
#> 299   Primary          Low
#> 300 Secondary       Middle
#> 301   Primary Lower middle
#> 302 Secondary Lower middle

Likerts <- c("Low", "Upper low", "Lower middle", "Middle",
             "Upper middle", "Lower high", "High")

likert_construction(demosam, Likerts = Likerts, df1 = "many")
#>          name        Score
#> 1     Primary    Upper low
#> 2   Secondary Upper middle
#> 3     Primary    Upper low
#> 4   Secondary Upper middle
#> 5     Primary    Upper low
#> 6   Secondary Upper middle
#> 7     Primary    Upper low
#> 8   Secondary Upper middle
#> 9     Primary          Low
#> 10  Secondary Lower middle
#> 11    Primary         <NA>
#> 12  Secondary Upper middle
#> 13    Primary         <NA>
#> 14  Secondary Upper middle
#> 15    Primary       Middle
#> 16  Secondary Upper middle
#> 17    Primary    Upper low
#> 18  Secondary Upper middle
#> 19    Primary    Upper low
#> 20  Secondary Upper middle
#> 21    Primary    Upper low
#> 22  Secondary Upper middle
#> 23    Primary    Upper low
#> 24  Secondary Upper middle
#> 25    Primary         <NA>
#> 26  Secondary Upper middle
#> 27    Primary    Upper low
#> 28  Secondary Upper middle
#> 29    Primary         <NA>
#> 30  Secondary Upper middle
#> 31    Primary    Upper low
#> 32  Secondary Upper middle
#> 33    Primary    Upper low
#> 34  Secondary Upper middle
#> 35    Primary       Middle
#> 36  Secondary Upper middle
#> 37    Primary    Upper low
#> 38  Secondary Upper middle
#> 39    Primary    Upper low
#> 40  Secondary Upper middle
#> 41    Primary         <NA>
#> 42  Secondary Upper middle
#> 43    Primary    Upper low
#> 44  Secondary Upper middle
#> 45    Primary         <NA>
#> 46  Secondary Upper middle
#> 47    Primary         <NA>
#> 48  Secondary Upper middle
#> 49    Primary    Upper low
#> 50  Secondary Upper middle
#> 51    Primary         <NA>
#> 52  Secondary Upper middle
#> 53    Primary    Upper low
#> 54  Secondary Upper middle
#> 55    Primary       Middle
#> 56  Secondary Upper middle
#> 57    Primary    Upper low
#> 58  Secondary Upper middle
#> 59    Primary         <NA>
#> 60  Secondary Upper middle
#> 61    Primary         <NA>
#> 62  Secondary       Middle
#> 63    Primary    Upper low
#> 64  Secondary Upper middle
#> 65    Primary         <NA>
#> 66  Secondary Upper middle
#> 67    Primary         <NA>
#> 68  Secondary Upper middle
#> 69    Primary         <NA>
#> 70  Secondary Upper middle
#> 71    Primary    Upper low
#> 72  Secondary Upper middle
#> 73    Primary    Upper low
#> 74  Secondary Lower middle
#> 75    Primary         <NA>
#> 76  Secondary Upper middle
#> 77    Primary         <NA>
#> 78  Secondary       Middle
#> 79    Primary    Upper low
#> 80  Secondary Upper middle
#> 81    Primary    Upper low
#> 82  Secondary Upper middle
#> 83    Primary    Upper low
#> 84  Secondary Upper middle
#> 85    Primary       Middle
#> 86  Secondary Upper middle
#> 87    Primary    Upper low
#> 88  Secondary Upper middle
#> 89    Primary    Upper low
#> 90  Secondary Upper middle
#> 91    Primary    Upper low
#> 92  Secondary Upper middle
#> 93    Primary    Upper low
#> 94  Secondary Upper middle
#> 95    Primary    Upper low
#> 96  Secondary Upper middle
#> 97    Primary    Upper low
#> 98  Secondary Upper middle
#> 99    Primary    Upper low
#> 100 Secondary Upper middle
#> 101   Primary         <NA>
#> 102 Secondary Upper middle
#> 103   Primary         <NA>
#> 104 Secondary Upper middle
#> 105   Primary    Upper low
#> 106 Secondary Upper middle
#> 107   Primary         <NA>
#> 108 Secondary Upper middle
#> 109   Primary         <NA>
#> 110 Secondary Upper middle
#> 111   Primary         <NA>
#> 112 Secondary Upper middle
#> 113   Primary         <NA>
#> 114 Secondary Upper middle
#> 115   Primary Upper middle
#> 116 Secondary Upper middle
#> 117   Primary    Upper low
#> 118 Secondary Upper middle
#> 119   Primary         <NA>
#> 120 Secondary Upper middle
#> 121   Primary         <NA>
#> 122 Secondary Upper middle
#> 123   Primary         <NA>
#> 124 Secondary Upper middle
#> 125   Primary         <NA>
#> 126 Secondary Upper middle
#> 127   Primary         <NA>
#> 128 Secondary Upper middle
#> 129   Primary         <NA>
#> 130 Secondary Upper middle
#> 131   Primary    Upper low
#> 132 Secondary       Middle
#> 133   Primary         <NA>
#> 134 Secondary Upper middle
#> 135   Primary Lower middle
#> 136 Secondary Upper middle
#> 137   Primary    Upper low
#> 138 Secondary       Middle
#> 139   Primary    Upper low
#> 140 Secondary Upper middle
#> 141   Primary    Upper low
#> 142 Secondary Upper middle
#> 143   Primary    Upper low
#> 144 Secondary Upper middle
#> 145   Primary    Upper low
#> 146 Secondary Upper middle
#> 147   Primary    Upper low
#> 148 Secondary Upper middle
#> 149   Primary         <NA>
#> 150 Secondary Upper middle
#> 151   Primary         <NA>
#> 152 Secondary Upper middle
#> 153   Primary         <NA>
#> 154 Secondary Upper middle
#> 155   Primary         <NA>
#> 156 Secondary Upper middle
#> 157   Primary Lower middle
#> 158 Secondary Upper middle
#> 159   Primary         <NA>
#> 160 Secondary       Middle
#> 161   Primary         <NA>
#> 162 Secondary Upper middle
#> 163   Primary         <NA>
#> 164 Secondary Upper middle
#> 165   Primary         <NA>
#> 166 Secondary Upper middle
#> 167   Primary         <NA>
#> 168 Secondary Upper middle
#> 169   Primary    Upper low
#> 170 Secondary Upper middle
#> 171   Primary    Upper low
#> 172 Secondary Upper middle
#> 173   Primary    Upper low
#> 174 Secondary       Middle
#> 175   Primary    Upper low
#> 176 Secondary Upper middle
#> 177   Primary    Upper low
#> 178 Secondary Upper middle
#> 179   Primary    Upper low
#> 180 Secondary Upper middle
#> 181   Primary    Upper low
#> 182 Secondary Upper middle
#> 183   Primary    Upper low
#> 184 Secondary Upper middle
#> 185   Primary    Upper low
#> 186 Secondary Upper middle
#> 187   Primary    Upper low
#> 188 Secondary Upper middle
#> 189   Primary    Upper low
#> 190 Secondary Upper middle
#> 191   Primary    Upper low
#> 192 Secondary Upper middle
#> 193   Primary    Upper low
#> 194 Secondary       Middle
#> 195   Primary    Upper low
#> 196 Secondary Upper middle
#> 197   Primary    Upper low
#> 198 Secondary Upper middle
#> 199   Primary         <NA>
#> 200 Secondary Upper middle
#> 201   Primary         <NA>
#> 202 Secondary Upper middle
#> 203   Primary    Upper low
#> 204 Secondary Upper middle
#> 205   Primary         <NA>
#> 206 Secondary Upper middle
#> 207   Primary         <NA>
#> 208 Secondary Upper middle
#> 209   Primary    Upper low
#> 210 Secondary Upper middle
#> 211   Primary         <NA>
#> 212 Secondary       Middle
#> 213   Primary    Upper low
#> 214 Secondary Upper middle
#> 215   Primary    Upper low
#> 216 Secondary Upper middle
#> 217   Primary    Upper low
#> 218 Secondary Upper middle
#> 219   Primary         <NA>
#> 220 Secondary Upper middle
#> 221   Primary         <NA>
#> 222 Secondary       Middle
#> 223   Primary    Upper low
#> 224 Secondary Upper middle
#> 225   Primary    Upper low
#> 226 Secondary Upper middle
#> 227   Primary    Upper low
#> 228 Secondary Upper middle
#> 229   Primary    Upper low
#> 230 Secondary Upper middle
#> 231   Primary    Upper low
#> 232 Secondary Upper middle
#> 233   Primary    Upper low
#> 234 Secondary Upper middle
#> 235   Primary    Upper low
#> 236 Secondary       Middle
#> 237   Primary    Upper low
#> 238 Secondary Upper middle
#> 239   Primary         <NA>
#> 240 Secondary Upper middle
#> 241   Primary    Upper low
#> 242 Secondary Upper middle
#> 243   Primary         <NA>
#> 244 Secondary Upper middle
#> 245   Primary         <NA>
#> 246 Secondary       Middle
#> 247   Primary    Upper low
#> 248 Secondary Upper middle
#> 249   Primary    Upper low
#> 250 Secondary Upper middle
#> 251   Primary Upper middle
#> 252 Secondary Upper middle
#> 253   Primary         <NA>
#> 254 Secondary       Middle
#> 255   Primary    Upper low
#> 256 Secondary Upper middle
#> 257   Primary    Upper low
#> 258 Secondary Upper middle
#> 259   Primary Lower middle
#> 260 Secondary Upper middle
#> 261   Primary         <NA>
#> 262 Secondary Upper middle
#> 263   Primary       Middle
#> 264 Secondary       Middle
#> 265   Primary         <NA>
#> 266 Secondary Upper middle
#> 267   Primary    Upper low
#> 268 Secondary Upper middle
#> 269   Primary    Upper low
#> 270 Secondary Upper middle
#> 271   Primary    Upper low
#> 272 Secondary Upper middle
#> 273   Primary    Upper low
#> 274 Secondary Upper middle
#> 275   Primary         <NA>
#> 276 Secondary Upper middle
#> 277   Primary          Low
#> 278 Secondary Upper middle
#> 279   Primary Lower middle
#> 280 Secondary Upper middle
#> 281   Primary         <NA>
#> 282 Secondary       Middle
#> 283   Primary Lower middle
#> 284 Secondary Lower middle
#> 285   Primary    Upper low
#> 286 Secondary Upper middle
#> 287   Primary    Upper low
#> 288 Secondary Upper middle
#> 289   Primary    Upper low
#> 290 Secondary Upper middle
#> 291   Primary    Upper low
#> 292 Secondary Upper middle
#> 293   Primary    Upper low
#> 294 Secondary Upper middle
#> 295   Primary          Low
#> 296 Secondary       Middle
#> 297   Primary       Middle
#> 298 Secondary       Middle
#> 299   Primary    Upper low
#> 300 Secondary Upper middle
#> 301   Primary       Middle
#> 302 Secondary       Middle

Likerts <- c("Low", "Middle", "Upper middle", "Lower high", "High")

likert_construction(demosam, Likerts = Likerts, df1 = "many")
#>          name        Score
#> 1     Primary       Middle
#> 2   Secondary         High
#> 3     Primary       Middle
#> 4   Secondary         High
#> 5     Primary       Middle
#> 6   Secondary         High
#> 7     Primary       Middle
#> 8   Secondary         High
#> 9     Primary          Low
#> 10  Secondary Upper middle
#> 11    Primary         <NA>
#> 12  Secondary         High
#> 13    Primary         <NA>
#> 14  Secondary         High
#> 15    Primary   Lower high
#> 16  Secondary         High
#> 17    Primary       Middle
#> 18  Secondary         High
#> 19    Primary       Middle
#> 20  Secondary         High
#> 21    Primary       Middle
#> 22  Secondary         High
#> 23    Primary       Middle
#> 24  Secondary         High
#> 25    Primary         <NA>
#> 26  Secondary         High
#> 27    Primary       Middle
#> 28  Secondary         High
#> 29    Primary         <NA>
#> 30  Secondary         High
#> 31    Primary       Middle
#> 32  Secondary         High
#> 33    Primary       Middle
#> 34  Secondary         High
#> 35    Primary   Lower high
#> 36  Secondary         High
#> 37    Primary       Middle
#> 38  Secondary         High
#> 39    Primary       Middle
#> 40  Secondary         High
#> 41    Primary         <NA>
#> 42  Secondary         High
#> 43    Primary       Middle
#> 44  Secondary         High
#> 45    Primary         <NA>
#> 46  Secondary         High
#> 47    Primary         <NA>
#> 48  Secondary         High
#> 49    Primary       Middle
#> 50  Secondary         High
#> 51    Primary         <NA>
#> 52  Secondary         High
#> 53    Primary       Middle
#> 54  Secondary         High
#> 55    Primary   Lower high
#> 56  Secondary         High
#> 57    Primary       Middle
#> 58  Secondary         High
#> 59    Primary         <NA>
#> 60  Secondary         High
#> 61    Primary         <NA>
#> 62  Secondary   Lower high
#> 63    Primary       Middle
#> 64  Secondary         High
#> 65    Primary         <NA>
#> 66  Secondary         High
#> 67    Primary         <NA>
#> 68  Secondary         High
#> 69    Primary         <NA>
#> 70  Secondary         High
#> 71    Primary       Middle
#> 72  Secondary         High
#> 73    Primary       Middle
#> 74  Secondary Upper middle
#> 75    Primary         <NA>
#> 76  Secondary         High
#> 77    Primary         <NA>
#> 78  Secondary   Lower high
#> 79    Primary       Middle
#> 80  Secondary         High
#> 81    Primary       Middle
#> 82  Secondary         High
#> 83    Primary       Middle
#> 84  Secondary         High
#> 85    Primary   Lower high
#> 86  Secondary         High
#> 87    Primary       Middle
#> 88  Secondary         High
#> 89    Primary       Middle
#> 90  Secondary         High
#> 91    Primary       Middle
#> 92  Secondary         High
#> 93    Primary       Middle
#> 94  Secondary         High
#> 95    Primary       Middle
#> 96  Secondary         High
#> 97    Primary       Middle
#> 98  Secondary         High
#> 99    Primary       Middle
#> 100 Secondary         High
#> 101   Primary         <NA>
#> 102 Secondary         High
#> 103   Primary         <NA>
#> 104 Secondary         High
#> 105   Primary       Middle
#> 106 Secondary         High
#> 107   Primary         <NA>
#> 108 Secondary         High
#> 109   Primary         <NA>
#> 110 Secondary         High
#> 111   Primary         <NA>
#> 112 Secondary         High
#> 113   Primary         <NA>
#> 114 Secondary         High
#> 115   Primary         High
#> 116 Secondary         High
#> 117   Primary       Middle
#> 118 Secondary         High
#> 119   Primary         <NA>
#> 120 Secondary         High
#> 121   Primary         <NA>
#> 122 Secondary         High
#> 123   Primary         <NA>
#> 124 Secondary         High
#> 125   Primary         <NA>
#> 126 Secondary         High
#> 127   Primary         <NA>
#> 128 Secondary         High
#> 129   Primary         <NA>
#> 130 Secondary         High
#> 131   Primary       Middle
#> 132 Secondary   Lower high
#> 133   Primary         <NA>
#> 134 Secondary         High
#> 135   Primary Upper middle
#> 136 Secondary         High
#> 137   Primary       Middle
#> 138 Secondary   Lower high
#> 139   Primary       Middle
#> 140 Secondary         High
#> 141   Primary       Middle
#> 142 Secondary         High
#> 143   Primary       Middle
#> 144 Secondary         High
#> 145   Primary       Middle
#> 146 Secondary         High
#> 147   Primary       Middle
#> 148 Secondary         High
#> 149   Primary         <NA>
#> 150 Secondary         High
#> 151   Primary         <NA>
#> 152 Secondary         High
#> 153   Primary         <NA>
#> 154 Secondary         High
#> 155   Primary         <NA>
#> 156 Secondary         High
#> 157   Primary Upper middle
#> 158 Secondary         High
#> 159   Primary         <NA>
#> 160 Secondary   Lower high
#> 161   Primary         <NA>
#> 162 Secondary         High
#> 163   Primary         <NA>
#> 164 Secondary         High
#> 165   Primary         <NA>
#> 166 Secondary         High
#> 167   Primary         <NA>
#> 168 Secondary         High
#> 169   Primary       Middle
#> 170 Secondary         High
#> 171   Primary       Middle
#> 172 Secondary         High
#> 173   Primary       Middle
#> 174 Secondary   Lower high
#> 175   Primary       Middle
#> 176 Secondary         High
#> 177   Primary       Middle
#> 178 Secondary         High
#> 179   Primary       Middle
#> 180 Secondary         High
#> 181   Primary       Middle
#> 182 Secondary         High
#> 183   Primary       Middle
#> 184 Secondary         High
#> 185   Primary       Middle
#> 186 Secondary         High
#> 187   Primary       Middle
#> 188 Secondary         High
#> 189   Primary       Middle
#> 190 Secondary         High
#> 191   Primary       Middle
#> 192 Secondary         High
#> 193   Primary       Middle
#> 194 Secondary   Lower high
#> 195   Primary       Middle
#> 196 Secondary         High
#> 197   Primary       Middle
#> 198 Secondary         High
#> 199   Primary         <NA>
#> 200 Secondary         High
#> 201   Primary         <NA>
#> 202 Secondary         High
#> 203   Primary       Middle
#> 204 Secondary         High
#> 205   Primary         <NA>
#> 206 Secondary         High
#> 207   Primary         <NA>
#> 208 Secondary         High
#> 209   Primary       Middle
#> 210 Secondary         High
#> 211   Primary         <NA>
#> 212 Secondary   Lower high
#> 213   Primary       Middle
#> 214 Secondary         High
#> 215   Primary       Middle
#> 216 Secondary         High
#> 217   Primary       Middle
#> 218 Secondary         High
#> 219   Primary         <NA>
#> 220 Secondary         High
#> 221   Primary         <NA>
#> 222 Secondary   Lower high
#> 223   Primary       Middle
#> 224 Secondary         High
#> 225   Primary       Middle
#> 226 Secondary         High
#> 227   Primary       Middle
#> 228 Secondary         High
#> 229   Primary       Middle
#> 230 Secondary         High
#> 231   Primary       Middle
#> 232 Secondary         High
#> 233   Primary       Middle
#> 234 Secondary         High
#> 235   Primary       Middle
#> 236 Secondary   Lower high
#> 237   Primary       Middle
#> 238 Secondary         High
#> 239   Primary         <NA>
#> 240 Secondary         High
#> 241   Primary       Middle
#> 242 Secondary         High
#> 243   Primary         <NA>
#> 244 Secondary         High
#> 245   Primary         <NA>
#> 246 Secondary   Lower high
#> 247   Primary       Middle
#> 248 Secondary         High
#> 249   Primary       Middle
#> 250 Secondary         High
#> 251   Primary         High
#> 252 Secondary         High
#> 253   Primary         <NA>
#> 254 Secondary   Lower high
#> 255   Primary       Middle
#> 256 Secondary         High
#> 257   Primary       Middle
#> 258 Secondary         High
#> 259   Primary Upper middle
#> 260 Secondary         High
#> 261   Primary         <NA>
#> 262 Secondary         High
#> 263   Primary   Lower high
#> 264 Secondary   Lower high
#> 265   Primary         <NA>
#> 266 Secondary         High
#> 267   Primary       Middle
#> 268 Secondary         High
#> 269   Primary       Middle
#> 270 Secondary         High
#> 271   Primary       Middle
#> 272 Secondary         High
#> 273   Primary       Middle
#> 274 Secondary         High
#> 275   Primary         <NA>
#> 276 Secondary         High
#> 277   Primary          Low
#> 278 Secondary         High
#> 279   Primary Upper middle
#> 280 Secondary         High
#> 281   Primary         <NA>
#> 282 Secondary   Lower high
#> 283   Primary Upper middle
#> 284 Secondary Upper middle
#> 285   Primary       Middle
#> 286 Secondary         High
#> 287   Primary       Middle
#> 288 Secondary         High
#> 289   Primary       Middle
#> 290 Secondary         High
#> 291   Primary       Middle
#> 292 Secondary         High
#> 293   Primary       Middle
#> 294 Secondary         High
#> 295   Primary          Low
#> 296 Secondary   Lower high
#> 297   Primary   Lower high
#> 298 Secondary   Lower high
#> 299   Primary       Middle
#> 300 Secondary         High
#> 301   Primary   Lower high
#> 302 Secondary   Lower high
```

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
#>   [1] "Upper middle" "Upper middle" "Upper middle" "Upper middle" "Middle"      
#>   [6] "Lower middle" "Upper low"    "High"         "Upper middle" "Upper middle"
#>  [11] "Upper middle" "Upper middle" "Lower middle" "Upper middle" "Low"         
#>  [16] "Upper middle" "Upper middle" "High"         "Upper middle" "Upper middle"
#>  [21] "Low"          "Upper middle" NA             NA             "Upper middle"
#>  [26] NA             "Upper middle" "High"         "Upper middle" "Low"         
#>  [31] NA             "Upper middle" NA             NA             "Lower middle"
#>  [36] "Upper middle" "Upper middle" "Lower middle" "Low"          "Upper middle"
#>  [41] "Upper middle" "Upper middle" "High"         "Upper middle" "Upper middle"
#>  [46] "Upper middle" "Upper middle" "Upper middle" "Upper middle" "Upper middle"
#>  [51] NA             NA             "Upper middle" NA             NA            
#>  [56] NA             NA             "Upper high"   "Upper middle" NA            
#>  [61] NA             NA             NA             NA             NA            
#>  [66] "Upper middle" NA             "Lower high"   "Upper middle" "Upper middle"
#>  [71] "Upper middle" "Upper middle" "Upper middle" "Upper middle" NA            
#>  [76] NA             NA             NA             "Lower high"   NA            
#>  [81] NA             NA             NA             NA             "Upper middle"
#>  [86] "Upper middle" "Upper middle" "Upper middle" "Upper middle" "Upper middle"
#>  [91] "Upper middle" "Upper middle" "Upper middle" "Upper middle" "Upper middle"
#>  [96] "Upper middle" "Upper middle" "Upper middle" "Upper middle" NA            
#> [101] NA             "Upper middle" NA             NA             "Upper middle"
#> [106] NA             "Upper middle" "Upper middle" "Upper middle" NA            
#> [111] NA             "Upper middle" "Upper middle" "Upper middle" "Upper middle"
#> [116] "Upper middle" "Upper middle" "Upper middle" "Upper middle" NA            
#> [121] "Upper middle" "Lower middle" "Upper low"    "Upper middle" "Upper middle"
#> [126] "Upper high"   NA             "Upper middle" "Upper middle" "Lower high"  
#> [131] "Low"          "High"         NA             "Upper middle" "Upper middle"
#> [136] "Upper middle" "Upper middle" "Lower middle" "Middle"       "Lower high"  
#> [141] "Lower middle" "Lower high"   "Upper middle" "Upper middle" "Upper middle"
#> [146] "Upper middle" "Upper middle" "Middle"       "High"         "Upper middle"
#> [151] "High"        

Likerts <- c("Low", "Upper low", "Lower middle", "Middle",
             "Upper middle", "Lower high", "High")

likert_construction(demosam$Primary, Likerts = Likerts)
#>   [1] "Middle"       "Middle"       "Middle"       "Middle"       "Lower middle"
#>   [6] "Upper low"    "Low"          "Lower high"   "Middle"       "Middle"      
#>  [11] "Middle"       "Middle"       "Upper low"    "Middle"       NA            
#>  [16] "Middle"       "Middle"       "Lower high"   "Middle"       "Middle"      
#>  [21] NA             "Middle"       NA             NA             "Middle"      
#>  [26] NA             "Middle"       "Lower high"   "Middle"       NA            
#>  [31] NA             "Middle"       NA             NA             "Upper low"   
#>  [36] "Middle"       "Middle"       "Upper low"    NA             "Middle"      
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
#> [121] "Middle"       "Upper low"    "Low"          "Middle"       "Middle"      
#> [126] "High"         NA             "Middle"       "Middle"       "Upper middle"
#> [131] NA             "Lower high"   NA             "Middle"       "Middle"      
#> [136] "Middle"       "Middle"       "Upper low"    "Lower middle" "Upper middle"
#> [141] "Upper low"    "Upper middle" "Middle"       "Middle"       "Middle"      
#> [146] "Middle"       "Middle"       "Lower middle" "Lower high"   "Middle"      
#> [151] "Lower high"  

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
#> 1     Primary Upper middle
#> 2   Secondary   Upper high
#> 3     Primary Upper middle
#> 4   Secondary   Upper high
#> 5     Primary Upper middle
#> 6   Secondary   Upper high
#> 7     Primary Upper middle
#> 8   Secondary   Upper high
#> 9     Primary       Middle
#> 10  Secondary   Lower high
#> 11    Primary Lower middle
#> 12  Secondary   Upper high
#> 13    Primary    Upper low
#> 14  Secondary   Upper high
#> 15    Primary         High
#> 16  Secondary   Upper high
#> 17    Primary Upper middle
#> 18  Secondary   Upper high
#> 19    Primary Upper middle
#> 20  Secondary   Upper high
#> 21    Primary Upper middle
#> 22  Secondary   Upper high
#> 23    Primary Upper middle
#> 24  Secondary   Upper high
#> 25    Primary Lower middle
#> 26  Secondary   Upper high
#> 27    Primary Upper middle
#> 28  Secondary   Upper high
#> 29    Primary          Low
#> 30  Secondary   Upper high
#> 31    Primary Upper middle
#> 32  Secondary   Upper high
#> 33    Primary Upper middle
#> 34  Secondary   Upper high
#> 35    Primary         High
#> 36  Secondary   Upper high
#> 37    Primary Upper middle
#> 38  Secondary   Upper high
#> 39    Primary Upper middle
#> 40  Secondary   Upper high
#> 41    Primary          Low
#> 42  Secondary   Upper high
#> 43    Primary Upper middle
#> 44  Secondary   Upper high
#> 45    Primary         <NA>
#> 46  Secondary   Upper high
#> 47    Primary         <NA>
#> 48  Secondary   Upper high
#> 49    Primary Upper middle
#> 50  Secondary   Upper high
#> 51    Primary         <NA>
#> 52  Secondary   Upper high
#> 53    Primary Upper middle
#> 54  Secondary   Upper high
#> 55    Primary         High
#> 56  Secondary   Upper high
#> 57    Primary Upper middle
#> 58  Secondary   Upper high
#> 59    Primary          Low
#> 60  Secondary   Upper high
#> 61    Primary         <NA>
#> 62  Secondary         High
#> 63    Primary Upper middle
#> 64  Secondary   Upper high
#> 65    Primary         <NA>
#> 66  Secondary   Upper high
#> 67    Primary         <NA>
#> 68  Secondary   Upper high
#> 69    Primary Lower middle
#> 70  Secondary   Upper high
#> 71    Primary Upper middle
#> 72  Secondary   Upper high
#> 73    Primary Upper middle
#> 74  Secondary   Lower high
#> 75    Primary Lower middle
#> 76  Secondary   Upper high
#> 77    Primary          Low
#> 78  Secondary         High
#> 79    Primary Upper middle
#> 80  Secondary   Upper high
#> 81    Primary Upper middle
#> 82  Secondary   Upper high
#> 83    Primary Upper middle
#> 84  Secondary   Upper high
#> 85    Primary         High
#> 86  Secondary   Upper high
#> 87    Primary Upper middle
#> 88  Secondary   Upper high
#> 89    Primary Upper middle
#> 90  Secondary   Upper high
#> 91    Primary Upper middle
#> 92  Secondary   Upper high
#> 93    Primary Upper middle
#> 94  Secondary   Upper high
#> 95    Primary Upper middle
#> 96  Secondary   Upper high
#> 97    Primary Upper middle
#> 98  Secondary   Upper high
#> 99    Primary Upper middle
#> 100 Secondary   Upper high
#> 101   Primary         <NA>
#> 102 Secondary   Upper high
#> 103   Primary         <NA>
#> 104 Secondary   Upper high
#> 105   Primary Upper middle
#> 106 Secondary   Upper high
#> 107   Primary         <NA>
#> 108 Secondary   Upper high
#> 109   Primary         <NA>
#> 110 Secondary   Upper high
#> 111   Primary         <NA>
#> 112 Secondary   Upper high
#> 113   Primary         <NA>
#> 114 Secondary   Upper high
#> 115   Primary   Upper high
#> 116 Secondary   Upper high
#> 117   Primary Upper middle
#> 118 Secondary   Upper high
#> 119   Primary         <NA>
#> 120 Secondary   Upper high
#> 121   Primary         <NA>
#> 122 Secondary   Upper high
#> 123   Primary         <NA>
#> 124 Secondary   Upper high
#> 125   Primary         <NA>
#> 126 Secondary   Upper high
#> 127   Primary         <NA>
#> 128 Secondary   Upper high
#> 129   Primary         <NA>
#> 130 Secondary   Upper high
#> 131   Primary Upper middle
#> 132 Secondary         High
#> 133   Primary         <NA>
#> 134 Secondary   Upper high
#> 135   Primary   Lower high
#> 136 Secondary   Upper high
#> 137   Primary Upper middle
#> 138 Secondary         High
#> 139   Primary Upper middle
#> 140 Secondary   Upper high
#> 141   Primary Upper middle
#> 142 Secondary   Upper high
#> 143   Primary Upper middle
#> 144 Secondary   Upper high
#> 145   Primary Upper middle
#> 146 Secondary   Upper high
#> 147   Primary Upper middle
#> 148 Secondary   Upper high
#> 149   Primary         <NA>
#> 150 Secondary   Upper high
#> 151   Primary         <NA>
#> 152 Secondary   Upper high
#> 153   Primary         <NA>
#> 154 Secondary   Upper high
#> 155   Primary         <NA>
#> 156 Secondary   Upper high
#> 157   Primary   Lower high
#> 158 Secondary   Upper high
#> 159   Primary         <NA>
#> 160 Secondary         High
#> 161   Primary         <NA>
#> 162 Secondary   Upper high
#> 163   Primary         <NA>
#> 164 Secondary   Upper high
#> 165   Primary         <NA>
#> 166 Secondary   Upper high
#> 167   Primary         <NA>
#> 168 Secondary   Upper high
#> 169   Primary Upper middle
#> 170 Secondary   Upper high
#> 171   Primary Upper middle
#> 172 Secondary   Upper high
#> 173   Primary Upper middle
#> 174 Secondary         High
#> 175   Primary Upper middle
#> 176 Secondary   Upper high
#> 177   Primary Upper middle
#> 178 Secondary   Upper high
#> 179   Primary Upper middle
#> 180 Secondary   Upper high
#> 181   Primary Upper middle
#> 182 Secondary   Upper high
#> 183   Primary Upper middle
#> 184 Secondary   Upper high
#> 185   Primary Upper middle
#> 186 Secondary   Upper high
#> 187   Primary Upper middle
#> 188 Secondary   Upper high
#> 189   Primary Upper middle
#> 190 Secondary   Upper high
#> 191   Primary Upper middle
#> 192 Secondary   Upper high
#> 193   Primary Upper middle
#> 194 Secondary         High
#> 195   Primary Upper middle
#> 196 Secondary   Upper high
#> 197   Primary Upper middle
#> 198 Secondary   Upper high
#> 199   Primary         <NA>
#> 200 Secondary   Upper high
#> 201   Primary         <NA>
#> 202 Secondary   Upper high
#> 203   Primary Upper middle
#> 204 Secondary   Upper high
#> 205   Primary         <NA>
#> 206 Secondary   Upper high
#> 207   Primary         <NA>
#> 208 Secondary   Upper high
#> 209   Primary Upper middle
#> 210 Secondary   Upper high
#> 211   Primary         <NA>
#> 212 Secondary         High
#> 213   Primary Upper middle
#> 214 Secondary   Upper high
#> 215   Primary Upper middle
#> 216 Secondary   Upper high
#> 217   Primary Upper middle
#> 218 Secondary   Upper high
#> 219   Primary         <NA>
#> 220 Secondary   Upper high
#> 221   Primary         <NA>
#> 222 Secondary         High
#> 223   Primary Upper middle
#> 224 Secondary   Upper high
#> 225   Primary Upper middle
#> 226 Secondary   Upper high
#> 227   Primary Upper middle
#> 228 Secondary   Upper high
#> 229   Primary Upper middle
#> 230 Secondary   Upper high
#> 231   Primary Upper middle
#> 232 Secondary   Upper high
#> 233   Primary Upper middle
#> 234 Secondary   Upper high
#> 235   Primary Upper middle
#> 236 Secondary         High
#> 237   Primary Upper middle
#> 238 Secondary   Upper high
#> 239   Primary         <NA>
#> 240 Secondary   Upper high
#> 241   Primary Upper middle
#> 242 Secondary   Upper high
#> 243   Primary Lower middle
#> 244 Secondary   Upper high
#> 245   Primary    Upper low
#> 246 Secondary         High
#> 247   Primary Upper middle
#> 248 Secondary   Upper high
#> 249   Primary Upper middle
#> 250 Secondary   Upper high
#> 251   Primary   Upper high
#> 252 Secondary   Upper high
#> 253   Primary         <NA>
#> 254 Secondary         High
#> 255   Primary Upper middle
#> 256 Secondary   Upper high
#> 257   Primary Upper middle
#> 258 Secondary   Upper high
#> 259   Primary   Lower high
#> 260 Secondary   Upper high
#> 261   Primary          Low
#> 262 Secondary   Upper high
#> 263   Primary         High
#> 264 Secondary         High
#> 265   Primary         <NA>
#> 266 Secondary   Upper high
#> 267   Primary Upper middle
#> 268 Secondary   Upper high
#> 269   Primary Upper middle
#> 270 Secondary   Upper high
#> 271   Primary Upper middle
#> 272 Secondary   Upper high
#> 273   Primary Upper middle
#> 274 Secondary   Upper high
#> 275   Primary Lower middle
#> 276 Secondary   Upper high
#> 277   Primary       Middle
#> 278 Secondary   Upper high
#> 279   Primary   Lower high
#> 280 Secondary   Upper high
#> 281   Primary Lower middle
#> 282 Secondary         High
#> 283   Primary   Lower high
#> 284 Secondary   Lower high
#> 285   Primary Upper middle
#> 286 Secondary   Upper high
#> 287   Primary Upper middle
#> 288 Secondary   Upper high
#> 289   Primary Upper middle
#> 290 Secondary   Upper high
#> 291   Primary Upper middle
#> 292 Secondary   Upper high
#> 293   Primary Upper middle
#> 294 Secondary   Upper high
#> 295   Primary       Middle
#> 296 Secondary         High
#> 297   Primary         High
#> 298 Secondary         High
#> 299   Primary Upper middle
#> 300 Secondary   Upper high
#> 301   Primary         High
#> 302 Secondary         High

Likerts <- c("Low", "Upper low", "Lower middle", "Middle",
             "Upper middle", "Lower high", "High")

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
#> 9     Primary Lower middle
#> 10  Secondary Upper middle
#> 11    Primary    Upper low
#> 12  Secondary         High
#> 13    Primary          Low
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
#> 25    Primary    Upper low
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
#> 69    Primary    Upper low
#> 70  Secondary         High
#> 71    Primary       Middle
#> 72  Secondary         High
#> 73    Primary       Middle
#> 74  Secondary Upper middle
#> 75    Primary    Upper low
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
#> 243   Primary    Upper low
#> 244 Secondary         High
#> 245   Primary          Low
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
#> 275   Primary    Upper low
#> 276 Secondary         High
#> 277   Primary Lower middle
#> 278 Secondary         High
#> 279   Primary Upper middle
#> 280 Secondary         High
#> 281   Primary    Upper low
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
#> 295   Primary Lower middle
#> 296 Secondary   Lower high
#> 297   Primary   Lower high
#> 298 Secondary   Lower high
#> 299   Primary       Middle
#> 300 Secondary         High
#> 301   Primary   Lower high
#> 302 Secondary   Lower high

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

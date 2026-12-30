# Starting_with_likertsuite

``` r

library(likertsuite)
```

• binary_construction: Converts categorical or text responses into dummy
variables (0 or 1). It is perfect for handling “yes/no” questions or
creating indicators for specific check-box selections.

• likert_construction: Group individual survey items together to build
clean Likert-scale questions. It handles the initial setup and
formatting so your rating scales look uniform.

• likert_conversion: Converts Likert text labels (like “Strongly Agree”)
into numeric scores (like 5), or vice versa. It removes the pain of
writing endless nested ifelse() statements.

• vector_description: Gives you a quick, honest look at your data
vectors. It goes beyond standard R summaries to show you missing data
percentages, unique value counts, and basic distributions.

• weight_construction: Calculates and applies survey weights. It ensures
your sample actually represents the population you are studying by
correcting for over- or under-sampling.

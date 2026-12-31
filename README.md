
<!-- README.md is generated from README.Rmd. Please edit that file -->

<!-- This README requires access to the vignettes in the package. Please run
     devtools::install(build_vignettes = TRUE) before knitting this to README.md -->

# likertsuite <img src="man/figures/oldlace2.png" align="right" alt="" width="150" height="150" />

<!-- Version 0.8-6 
&#10;Version 1.0.0; documentation built for `likertsuite` 2026-12-31
&#10;-->

<!-- badges: start -->

[![R-CMD-check](https://github.com/JobNmadu/likertsuite/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/JobNmadu/likertsuite/actions/workflows/R-CMD-check.yaml)
[![registry status
badge](https://jobnmadu.r-universe.dev/badges/:registry)](https://jobnmadu.r-universe.dev/)
[![name status
badge](https://jobnmadu.r-universe.dev/badges/:name)](https://jobnmadu.r-universe.dev/)
[![GitHub release (latest by
date)](https://img.shields.io/github/v/release/JobNmadu/likertsuite?color=green)](https://github.com/JobNmadu/likertsuite/releases/)
[![codecov](https://codecov.io/gh/JobNmadu/likertsuite/graph/badge.svg?token=RYV9KWHBN5)](https://app.codecov.io/gh/JobNmadu/likertsuite)
[![lifecycle:
stable](https://img.shields.io/badge/lifecycle-stable-brightgreen.svg)](https://lifecycle.r-lib.org/articles/stages.html#stable)
[![Project Status:
Active](https://www.repostatus.org/badges/latest/active.svg)](https://www.repostatus.org/#active)
[![downloads](https://cranlogs.r-pkg.org/badges/grand-total/likertsuite)](https://r-pkg.org/pkg/likertsuite)
<!-- badges: end --> <!--
[![codecov](https://codecov.io/gh/JobNmadu/likertsuite/graph/badge.svg?token=RYV9KWHBN5)](https://app.codecov.io/gh/JobNmadu/likertsuite)

[![lifecycle](https://img.shields.io/badge/lifecycle-stable-brightgreen.svg)](https://lifecycle.r-lib.org/articles/stages.html#stable)

-->

The **likertsuite** package is A toolkit designed for researchers and
analysts to transform raw questionnaire data into clean, ready-to-use
datasets for analysis. The package simplifies variable engineering and
data diagnostics by providing functions to clean, reshape, and prepare
survey data, with a specific focus on Likert items and rating scores. It
automates processing steps to convert raw survey responses into
structured data outputs optimized for regression, visualization, and
further statistical modeling (Koo & Yang, 2025).

## Installation

When released, the version of *likertsuite* can be installed from
*CRAN*. The canonical form for *CRAN* is:

    install.packages("likertsuite")

The development version is available now and can be installed from
[GitHub](https://github.com/JobNmadu/likertsuite) with:

``` r
# install.packages("devtools")
pak::pak("JobNmadu/likertsuite")
```

The development version can also be installed through
[r-universe](https://jobnmadu.r-universe.dev/likertsuite). Use the form:

``` r
install.packages("likertsuite", repos = c("https://jobnmadu.r-universe.dev", "https://cloud.r-project.org"))
```

## Basic usage

At present, the package exports the following functions:

1.  `binary_construction` Converts categorical or text responses into
    dummy variables (0 or 1). It is perfect for handling “yes/no”
    questions or creating indicators for specific check-box selections.

2.  `likert_construction` Group individual survey items together to
    build clean Likert-scale questions. It handles the initial setup and
    formatting so your rating scales look uniform.

3.  `likert_conversion` Converts Likert text labels (like “Strongly
    Agree”) into numeric scores (like 5), or vice versa. It removes the
    pain of writing endless nested ifelse() statements.

4.  `vector_description` Gives you a quick, honest look at your data
    vectors. It goes beyond standard R summaries to show you missing
    data percentages, unique value counts, and basic distributions.

5.  `weight_construction` Calculates and applies survey weights. It
    ensures your sample actually represents the population you are
    studying by correcting for over- or under-sampling.

## Citation

The citation information for this package can be obtained easily when
you run `citation("likertsuite")` in your `R` console.

``` r

citation("likertsuite")
#> To cite likertsuite in publications, please use
#> 
#>   Nmadu, J. (2026). likertsuite: Likert Data Construction, Conversion,
#>   Description and Management. R Package,
#>   https://github.com/JobNmadu/likertsuite
#> 
#> A BibTeX entry for LaTeX users is
#> 
#>   @Manual{,
#>     author = {Job Nmadu},
#>     title = {likertsuite: Likert Data Construction, Conversion, Description and Management},
#>     note = {R package},
#>     publisher = {GitHub},
#>     year = {2026},
#>     url = {https://jobnmadu.github.io/likertsuite/},
#>   }
```

## Suggested packages

Although not dependencies, the package derives functionally from a
number of other packages and so may require you to install them if not
already installed on your machine. Some of the packages are listed
below:

``` r
install.packages(c("testthat", "knitr", "rmarkdown", "tidyverse"))
```

Note that a *warning* (not *error*) is thrown up while estimating the
RMSE for the `Ensembled with equal weight` model. It was thoroughly
investigated and causes no harm. Efforts are still on to silence the
warning, which I will soon. The warning is one of such issues that is
general to R. If you set your *chunk option* to `warning = FALSE` you
will not notice the warning.

## Other suggestions?

The package is still very much in progress as such feedback,
particularly at this developmental stage, would be greatly welcome and
appreciated. Please fork your feedback at GitHub.

## Bibliography

Koo, M. & Yang, S.-W. 2025. Likert-Type Scale. *Encyclopedia* 5(18).
<https://doi.org/10.3390/encyclopedia5010018>

## Code of Conduct

Please note that the likertsuite project is released with a [Contributor
Code of
Conduct](https://contributor-covenant.org/version/2/0/CODE_OF_CONDUCT.html).
By contributing to this project, you agree to abide by its terms.

# Starting_with_likertsuite

## Installation

`likertsuite` is on development but very functional and stable and is
actively being watched for any issue.

likertsuite \<img src=“../man/figures/oldlace2.png” align=“right” alt=“”
width=“150” height=“150”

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

When released, the version of *likertsuite* can be installed from
*CRAN*. The canonical form for *CRAN* is:

    install.packages("likertsuite")

To install the development version of `likertsuite` from
[GitHub](https://github.com/JobNmadu/likertsuite), use the following
canonical form:

\
`# install.packages("devtools")`\
`pak``::`[`pak`](https://pak.r-lib.org/reference/pak.html)`(``"JobNmadu/likertsuite"``)`

The development version can also be installed through
[r-universe](https://jobnmadu.r-universe.dev/likertsuite). Use the form:

\
[`install.packages`](https://rdrr.io/r/utils/install.packages.html)`(``"likertsuite"``, repos ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"https://jobnmadu.r-universe.dev"``, ``"https://cloud.r-project.org"``)``)`

## Suggested packages

Suggested packages may need to be installed if not already installed on
your machine. Some of the packages are listed below:

\
[`install.packages`](https://rdrr.io/r/utils/install.packages.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``"testthat"``, ``"knitr"``, ``"rmarkdown"``, ``"tidyverse"``)``)`

## Citation

The citation information for this package can be obtained easily when
you run `citation("likertsuite")` in your `R` console.

    To cite likertsuite in publications, please use

      Nmadu, J. (2026). likertsuite: Likert Data Construction, Conversion,
      Description and Management. R Package,
      https://github.com/JobNmadu/likertsuite

    A BibTeX entry for LaTeX users is

      @Manual{,
        author = {Job Nmadu},
        title = {likertsuite: Likert Data Construction, Conversion, Description and Management},
        note = {R package},
        publisher = {GitHub},
        year = {2026},
        url = {https://jobnmadu.github.io/likertsuite/},
      }

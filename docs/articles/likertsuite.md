# likertsuite Environment

likertsuite \<img src=“../man/figures/oldlacse2.png” align=“right”
alt=“” width=“150” height=“150”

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

## Introduction

The **likertsuite** package is A toolkit designed for researchers and
analysts to transform raw questionnaire data into clean, ready-to-use
datasets for analysis. The package simplifies variable engineering and
data diagnostics by providing functions to clean, reshape, and prepare
survey data, with a specific focus on Likert items and rating scores. It
automates processing steps to convert raw survey responses into
structured data outputs optimized for regression, visualization, and
further statistical modeling.

### Installation

The released version of *likertsuite* can be installed from *CRAN*. The
canonical form for *CRAN* is:

    install.packages("likertsuite")

The development version is available now and can be installed from
[GitHub](https://github.com/JobNmadu/likertsuite) with:

\
`# install.packages("devtools")`\
`pak``::`[`pak`](https://pak.r-lib.org/reference/pak.html)`(``"JobNmadu/likertsuite"``)`

The development version can also be installed through
[r-universe](https://jobnmadu.r-universe.dev/likertsuite). Use the form:

\
[`install.packages`](https://rdrr.io/r/utils/install.packages.html)`(``"likertsuite"``, repos ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"https://jobnmadu.r-universe.dev"``, ``"https://cloud.r-project.org"``)``)`

Functions and their capacities as provided by the package.

## binary_construction: Convert Likert scores to binary variable

Converts categorical or text responses into dummy variables (0 or 1). It
is perfect for handling “yes/no” questions or creating indicators for
specific check-box selections.

    binary_construction(data, cutoff, ddf = TRUE)

    With the arguments: 

    `data`  The data.frame containing likert scores

    `cutoff`    The cut off score for the conversion. #' Typically should be around the median likert score.

    `ddf`   Optional which indicate if the data.frame contains more than one column. Defaults to TRUE, i.e., more than one.

### Examples

\
`Likert`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(`\
`  ``"Tertiary"``, ``"Secondary"``, ``"Primary"``, ``"Adult/In service"``,`\
`  ``"Vocational/Skills acquisition"``, ``"Qur'anic"``, ``"None"`\
`)`\
\
`Score`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``5``, ``4``, ``3``, ``2``, ``2``, ``2``, ``0``)`\
\
`biny`` ``<-`` `[`likert_conversion`](https://jobnmadu.github.io/likertsuite/reference/likert_conversion.md)`(``states_education``, ``Likert``, ``7``, ``Score``, ``"t"``)`\
\
[`binary_construction`](https://jobnmadu.github.io/likertsuite/reference/binary_construction.md)`(``biny``, ``3``, ddf ``=`` ``TRUE``)`\
\
[`binary_construction`](https://jobnmadu.github.io/likertsuite/reference/binary_construction.md)`(``biny``$``state06``, ``3``, ddf ``=`` ``FALSE``)`

## likert_construction: Convert numeric data to likert items

Group individual survey items together to build clean Likert-scale
questions. It handles the initial setup and formatting so your rating
scales look uniform.

    likert_construction(data, Likerts, Sign = NULL, Break = NULL, df1 = "one")

    With the arguments

    `data`  data.frame of numeric data to be constructed to likert items

    `Likerts`   Vector of likert items for the construction

    `Sign`  Optional, vector of logic operators to be used for the construction in the case of double numeric data. Must be the same length as the Likerts.

    `Break` Optional, vector of numeric breaks to be used for the construction in the case of double numeric data. Must be the same length as the Likerts and must be given if Sign is not NULL.

    `df1`   Optional, indicating whether data.frame has one or many columns. Defaults to one column,otherwise many.

### Example

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`likertsuite`](https://github.com/JobNmadu/likertsuite)`)`\
\
`Break`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(`\
`  ``55900``, ``111000``, ``167000``, ``222000``, ``278000``, ``333000``, ``389000``,`\
`  ``444000``, ``500000`\
`)`\
\
`Sign`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``"<="``, ``"<="``, ``"<="``, ``"<="``, ``"<="``, ``"<="``, ``"<="``, ``"<="``, ``">"``)`\
\
`Likerts`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(`\
`  ``"Lowest"``, ``"Low"``, ``"Upper low"``, ``"Lower middle"``, ``"Middle"``,`\
`  ``"Upper middle"``, ``"Lower high"``, ``"High"``, ``"Upper high"`\
`)`\
\
[`likert_construction`](https://jobnmadu.github.io/likertsuite/reference/likert_construction.md)`(``states_income``$``state01``,`\
`  Likerts ``=`` ``Likerts``, Sign ``=`` ``Sign``,`\
`  Break ``=`` ``Break`\
`)`\
\
[`likert_construction`](https://jobnmadu.github.io/likertsuite/reference/likert_construction.md)`(``states_income``,`\
`  Likerts ``=`` ``Likerts``, Sign ``=`` ``Sign``,`\
`  Break ``=`` ``Break``, df1 ``=`` ``"many"`\
`)`

## likert_conversion: Convert Likert text items to scores

Converts Likert text labels (like “Strongly Agree”) into numeric scores
(like 5), or vice versa. It removes the pain of writing endless nested
[`ifelse()`](https://rdrr.io/r/base/ifelse.html) statements.

    likert_conversion(data, Likert, number = 5, Score = NULL, ddk = TRUE)

    With the arguments:

    `data`  data.frame of likert items to be converted to scores

    `Likert`    A vector of likert items.

    `number`    Number indicating length of likert scores to be produced. The maximum length is 9.

    `Score`  Optional vector of likert scores corresponding to the likert items. This is useful were multiple items are converted to the same score. If not given, it takes the same length as number.

    `ddk`    Optional, indicating whether data.frame has one or many columns. Defaults to TRUE, i.e., one column.

### Example

\
`Likert`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(`\
`  ``"Tertiary"``, ``"Secondary"``, ``"Primary"``, ``"Adult/In service"``,`\
`  ``"Vocational/Skills acquisition"``, ``"Qur'anic"``, ``"None"`\
`)`\
\
`Score`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``5``, ``4``, ``3``, ``2``, ``2``, ``2``, ``0``)`\
\
[`likert_conversion`](https://jobnmadu.github.io/likertsuite/reference/likert_conversion.md)`(``states_education``, ``Likert``, ``7``, ``Score``, ``"t"``)`\
\
[`likert_conversion`](https://jobnmadu.github.io/likertsuite/reference/likert_conversion.md)`(``states_education``$``state01``, ``Likert``, ``7``, ``Score``)`

## vector_description: Description or distribution of Likert-type data

Gives you a quick, honest look at your data vectors. It goes beyond
standard R summaries to show you missing data percentages, unique value
counts, and basic distributions.

    vector_description(
      data,
      dataname = NULL,
      nature = NULL,
      nature_cut = NULL,
      nat_num = NULL,
      nat_fre = FALSE)

    With the arguments:

    `data`  Data to be described

    `dataname`  Optional vector "name" for the data, if not given defaults to Variable.

    `nature`    Optional indicator if data is *discrete or continuous*. Defaults to NULL i.e. discrete. Any string indicate continuous.

    `nature_cut`    Number of *frequency class* required. Defaults to NULL but must be provided if nature is not NULL.

    `nat_num`    Optional indicator if data is *text or numeric*. Defaults to NULL i.e. numeric. Any string indicate text.

    `nat_fre`   Optional indicator if data already has Freq column. Defaults to NULL i.e. *Freq* column is present. Any string indicate otherwise, i.e., *compute frequency* column.

### Examples

\
[`vector_description`](https://jobnmadu.github.io/likertsuite/reference/vector_description.md)`(``states_education``, nat_num ``=`` ``"t"``)`\
\
[`vector_description`](https://jobnmadu.github.io/likertsuite/reference/vector_description.md)`(``states_education``$``state04``, nat_fre ``=`` ``"t"``)`\
\
`ddf`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`[`table`](https://rdrr.io/r/base/table.html)`(``states_education``$``state07``)``)`\
[`vector_description`](https://jobnmadu.github.io/likertsuite/reference/vector_description.md)`(``ddf``)`\
\
[`vector_description`](https://jobnmadu.github.io/likertsuite/reference/vector_description.md)`(``states_income``, nature ``=`` ``"t"``, nature_cut ``=`` ``10``)`\
\
[`vector_description`](https://jobnmadu.github.io/likertsuite/reference/vector_description.md)`(``states_income``$``state06``, nature ``=`` ``"t"``, nature_cut ``=`` ``10``)`\
\
`Likert`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(`\
`  ``"Tertiary"``, ``"Secondary"``, ``"Primary"``, ``"Adult/In service"``,`\
`  ``"Vocational/Skills acquisition"``, ``"Qur'anic"``, ``"None"`\
`)`\
`Score`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``5``, ``4``, ``3``, ``2``, ``2``, ``2``, ``0``)`\
`biny`` ``<-`` `[`likert_conversion`](https://jobnmadu.github.io/likertsuite/reference/likert_conversion.md)`(``states_education``, ``Likert``, ``7``, ``Score``, ``"t"``)`\
\
[`vector_description`](https://jobnmadu.github.io/likertsuite/reference/vector_description.md)`(``biny``, nat_fre ``=`` ``"t"``)`

## weight_construction: Convert Likert-type data to indices

Calculates and applies survey weights. It ensures your sample actually
represents the population you are studying by correcting for over- or
under-sampling.

    weight_construction(data, Factor)

    With argument: 

    `data`  data.frame of binary data. Ideally, the data.frame should contain multiple columns.

    `Factor`    The weight which is a numeric vector.

### Example

\
`Likert`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(`\
`  ``"Tertiary"``, ``"Secondary"``, ``"Primary"``, ``"Adult/In service"``,`\
`  ``"Vocational/Skills acquisition"``, ``"Qur'anic"``, ``"None"`\
`)`\
\
`Score`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``5``, ``4``, ``3``, ``2``, ``2``, ``2``, ``0``)`\
\
`biny`` ``<-`` `[`likert_conversion`](https://jobnmadu.github.io/likertsuite/reference/likert_conversion.md)`(``states_education``, ``Likert``, ``7``, ``Score``, ``"t"``)`\
\
`biny`` ``<-`` `[`binary_construction`](https://jobnmadu.github.io/likertsuite/reference/binary_construction.md)`(``biny``, ``3``, ddf ``=`` ``TRUE``)`\
\
[`weight_construction`](https://jobnmadu.github.io/likertsuite/reference/weight_construction.md)`(``biny``, ``12``)`\
\
[`weight_construction`](https://jobnmadu.github.io/likertsuite/reference/weight_construction.md)`(``biny``$``state08``, ``4``)`

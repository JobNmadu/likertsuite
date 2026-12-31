test_that("binary_construction works", {

  library(likertsuite)
  library(tidyverse, quietly = T)

  Likert <- c("Tertiary", "Secondary", "Primary", "Adult/In service",
              "Vocational/Skills acquisition", "Qur'anic", "None")
  Score <- c(5, 4, 3, 2, 2, 2, 0)
  biny <- likert_conversion(states_education, Likert, 7, Score, "t")
  t1 <- binary_construction(biny, 3, ddf = TRUE)
  t2 <- binary_construction(biny$state06, 3, ddf = FALSE)

  expect_identical(t1, binary_construction(biny, 3, ddf = TRUE))

  expect_identical(t2, binary_construction(biny$state06, 3, ddf = FALSE))
})

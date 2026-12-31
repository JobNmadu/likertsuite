test_that("likert_conversion works", {

  library(likertsuite)
  library(tidyverse, quietly = T)

  Likert <- c("Tertiary", "Secondary", "Primary", "Adult/In service",
              "Vocational/Skills acquisition", "Qur'anic", "None")
  Score <- c(5, 4, 3, 2, 2, 2, 0)
  t1 <- likert_conversion(states_education, Likert, 7, Score, "t")
  t2 <- likert_conversion(states_education$state01, Likert, 7, Score)

  expect_identical(t1, likert_conversion(states_education, Likert, 7, Score, "t"))

  expect_identical(t2, likert_conversion(states_education$state01, Likert, 7, Score))

})

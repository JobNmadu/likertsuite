test_that("likert_conversion works", {

  library(likertsuite)
  library(tidyverse, quietly = T)

  Likert <- c("Tertiary", "Secondary", "Primary", "Adult/In service",
              "Vocational/Skills acquisition", "Qur'anic", "None")
  Score <- c(5, 4, 3, 2, 2, 2, 0)
  t1 <- likert_conversion(states_education, Likert, 7, Score, "t")
  t2 <- likert_conversion(states_education$state01, Likert, 7, Score)

  Likert1 <- c("Tertiary", "Secondary", "Primary", "Adult/In service", "None")
  Score1 <- c(5, 4, 3, 2, 0)
  t3 <- likert_conversion(states_education, Likert1, 5, Score1, "t")
  t4 <- likert_conversion(states_education$state01, Likert1, 5, Score1)

  Likert2 <- c("Tertiary", "Secondary", "None")
  Score2 <- c(5, 4, 0)
  t5 <- likert_conversion(states_education, Likert2, 3, Score2, "t")
  t6 <- likert_conversion(states_education$state01, Likert2, 3, Score2)

  expect_identical(t1, likert_conversion(states_education, Likert, 7, Score, "t"))

  expect_identical(t2, likert_conversion(states_education$state01, Likert, 7, Score))

  expect_identical(t3, likert_conversion(states_education, Likert1, 5, Score1, "t"))

  expect_identical(t4, likert_conversion(states_education$state01, Likert1, 5, Score1))

  expect_identical(t5, likert_conversion(states_education, Likert2, 3, Score2, "t"))

  expect_identical(t6, likert_conversion(states_education$state01, Likert2, 3, Score2))

})

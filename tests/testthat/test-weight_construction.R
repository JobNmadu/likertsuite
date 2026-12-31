test_that("weight_construction works", {

  library(likertsuite)
  library(tidyverse, quietly = T)

  Likert <- c("Tertiary", "Secondary", "Primary", "Adult/In service",
              "Vocational/Skills acquisition", "Qur'anic", "None")
  Score <- c(5, 4, 3, 2, 2, 2, 0)
  biny <- likert_conversion(states_education, Likert, 7, Score, "t")
  biny <- binary_construction(biny, 3, ddf = TRUE)
  t1 <- weight_construction(biny, 12)
  t2 <- weight_construction(biny$state08, 4)

  expect_identical(t1, weight_construction(biny, 12))

  expect_identical(t2, weight_construction(biny$state08, 4))

})

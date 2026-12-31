test_that("vector_description works", {

  library(likertsuite)
  library(tidyverse, quietly = T)

  t1 <- vector_description(states_education, nat_num = "t")
  t2 <- vector_description(states_education$state04, nat_fre = "t")
  ddf <- data.frame(table(states_education$state07))
  t3 <- vector_description(ddf)
  t4 <- vector_description(states_income, nature = "t", nature_cut = 10)
  t5 <- vector_description(states_income$state06, nature = "t", nature_cut = 10)
  Likert <- c("Tertiary", "Secondary", "Primary", "Adult/In service",
              "Vocational/Skills acquisition", "Qur'anic", "None")
  Score <- c(5, 4, 3, 2, 2, 2, 0)
  biny <- likert_conversion(states_education, Likert, 7, Score, "t")
  t6 <- vector_description(biny, nat_fre = "t")

  expect_identical(t1, vector_description(states_education, nat_num = "t"))

  expect_identical(t2, vector_description(states_education$state04, nat_fre = "t"))

  expect_identical(t3, vector_description(ddf))

  expect_identical(t4, vector_description(states_income, nature = "t", nature_cut = 10))

  expect_identical(t5, vector_description(states_income$state06, nature = "t", nature_cut = 10))

  expect_identical(t6, vector_description(biny, nat_fre = "t"))

})

test_that("likert_construction works", {


  library(likertsuite)
  library(tidyverse)

  Break <- c(55900, 111000, 167000, 222000, 278000, 333000, 389000,
             444000, 500000)
  Sign <- c("<=", "<=", "<=", "<=", "<=", "<=", "<=", "<=", ">")
  Likerts <- c("Lowest", "Low", "Upper low", "Lower middle", "Middle",
               "Upper middle", "Lower high", "High", "Upper high")
  t1 <- likert_construction(states_income$state01, Likerts = Likerts, Sign = Sign,
                      Break = Break)

  t2 <- likert_construction(states_income, Likerts = Likerts, Sign = Sign,
                      Break = Break, df1 = "many")

  expect_identical(t1, likert_construction(states_income$state01, Likerts = Likerts, Sign = Sign,
                                           Break = Break))

  expect_identical(t2, likert_construction(states_income, Likerts = Likerts, Sign = Sign,
                                           Break = Break, df1 = "many"))

})

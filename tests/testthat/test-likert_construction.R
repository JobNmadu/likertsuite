test_that("likert_construction works", {


  library(likertsuite)
  library(tidyverse, quietly = T)

  Break <- c(55900, 111000, 167000, 222000, 278000, 333000, 389000,
             444000, 500000)
  Sign <- c("<=", "<=", "<=", "<=", "<=", "<=", "<=", "<=", ">")
  Likerts <- c("Lowest", "Low", "Upper low", "Lower middle", "Middle",
               "Upper middle", "Lower high", "High", "Upper high")
  t1 <- likert_construction(states_income$state01, Likerts = Likerts, Sign = Sign,
                      Break = Break)

  t2 <- likert_construction(states_income, Likerts = Likerts, Sign = Sign,
                      Break = Break, df1 = "many")

  Break1 <- c(111000, 167000, 222000, 278000, 333000, 389000, 444000)
  Sign1 <- c("<=", "<=", "<=", "<=", "<=", "<=", ">")
  Likerts1 <- c("Low", "Upper low", "Lower middle", "Middle",
               "Upper middle", "Lower high", "High")

  t3 <- likert_construction(states_income$state01, Likerts = Likerts1, Sign = Sign1,
                            Break = Break1)

  t4 <- likert_construction(states_income, Likerts = Likerts1, Sign = Sign1,
                            Break = Break1, df1 = "many")

  Break2 <- c(111000, 167000, 333000, 389000, 444000)
  Sign2 <- c("<=", "<=", "<=", "<=", ">")
  Likerts2 <- c("Low", "Middle", "Upper middle", "Lower high", "High")

  t5 <- likert_construction(states_income$state01, Likerts = Likerts2, Sign = Sign2,
                            Break = Break2)

  t6 <- likert_construction(states_income, Likerts = Likerts2, Sign = Sign2,
                            Break = Break2, df1 = "many")

  Likerts7 <- c("Lowest", "Low", "Upper low", "Lower middle", "Middle",
               "Upper middle", "Lower high", "High", "Upper high")

  t7 <- likert_construction(demosam$Primary, Likerts = Likerts7)

  Likerts8 <- c("Low", "Upper low", "Lower middle", "Middle",
               "Upper middle", "Lower high", "High")

  t8 <- likert_construction(demosam$Primary, Likerts = Likerts8)

  Likerts9 <- c("Low", "Middle", "Upper middle", "Lower high", "High")

  t9 <- likert_construction(demosam$Primary, Likerts = Likerts9)

  Likerts10 <- c("Lowest", "Low", "Upper low", "Lower middle", "Middle",
               "Upper middle", "Lower high", "High", "Upper high")

  t10 <- likert_construction(demosam, Likerts = Likerts10, df1 = "many")

  Likerts11 <- c("Low", "Upper low", "Lower middle", "Middle",
               "Upper middle", "Lower high", "High")

  t11 <- likert_construction(demosam, Likerts = Likerts11, df1 = "many")

  Likerts12 <- c("Low", "Middle", "Upper middle", "Lower high", "High")

  t12 <- likert_construction(demosam, Likerts = Likerts12, df1 = "many")

  expect_identical(t1, likert_construction(states_income$state01, Likerts = Likerts, Sign = Sign,
                                           Break = Break))

  expect_identical(t2, likert_construction(states_income, Likerts = Likerts, Sign = Sign,
                                           Break = Break, df1 = "many"))

  expect_identical(t3, likert_construction(states_income$state01, Likerts = Likerts1, Sign = Sign1,
                                           Break = Break1))

  expect_identical(t4, likert_construction(states_income, Likerts = Likerts1, Sign = Sign1,
                                           Break = Break1, df1 = "many"))

  expect_identical(t5, likert_construction(states_income$state01, Likerts = Likerts2, Sign = Sign2,
                                           Break = Break2))

  expect_identical(t6, likert_construction(states_income, Likerts = Likerts2, Sign = Sign2,
                                           Break = Break2, df1 = "many"))

  expect_identical(t7, likert_construction(demosam$Primary, Likerts = Likerts7))

  expect_identical(t8, likert_construction(demosam$Primary, Likerts = Likerts8))

  expect_identical(t9, likert_construction(demosam$Primary, Likerts = Likerts9))

  expect_identical(t10, likert_construction(demosam, Likerts = Likerts10, df1 = "many"))

  expect_identical(t11, likert_construction(demosam, Likerts = Likerts11, df1 = "many"))

  expect_identical(t12, likert_construction(demosam, Likerts = Likerts12, df1 = "many"))
})

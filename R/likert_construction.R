#' Convert numeric data to likert items.
#'
#' @param data `data.frame` of numeric data to be constructed to likert items
#' @param Likerts Vector of likert items for the construction
#' @param Sign Optional, vector of logic operators to be used for the
#' construction in the case of __double__ numeric data. Must be the same length
#'  as the `Likerts`.
#' @param Break Optional, vector of numeric breaks to be used for the
#' construction in the case of __double__ numeric data. Must be the same length
#'  as the `Likerts` and must be given if `Sign` is not __NULL__.
#' @param df1 Optional, indicating whether data.frame has `one` or `many` columns.
#' Defaults to __one column__,otherwise __many__ .
#'
#' @returns A `vector` or a `data.frame`.
#' @export
#'
#' @examples
#' Break <- c(55900, 111000, 167000, 222000, 278000, 333000, 389000,
#'  444000, 500000)
#' Sign <- c("<=", "<=", "<=", "<=", "<=", "<=", "<=", "<=", ">")
#' Likerts <- c("Lowest", "Low", "Upper low", "Lower middle", "Middle",
#' "Upper middle", "Lower high", "High", "Upper high")
#' likert_construction(states_income$state01, Likerts = Likerts, Sign = Sign,
#'    Break = Break)
#'
#' likert_construction(states_income, Likerts = Likerts, Sign = Sign,
#'    Break = Break, df1 = "many")
#'
likert_construction <- function(data, Likerts, Sign = NULL, Break = NULL,
                                df1 = "one") {

  df1 <- df1
  Level <- length(Break)
  Sign <- Sign
  Break <- Break
  Scale <- 0
  name <- 0
  value <- 0
  data1 <- 0

  if (df1 == "one" & is.null(Sign)) {

    data <- data

  } else if (df1 == "one" & !is.null(Sign)) {

    value <- data.frame(value =  data)

    } else {
      data1 <- data |>
        tidyr::pivot_longer(cols = tidyselect::everything(),
                            names_to = "name",
                            values_to = "value")
      value <- data.frame(value = data1$value)
  }

  if (is.null(Sign)) {
    if (Level == 9) {
      if (df1 == "one") {
        df5 <-  dplyr::case_when(data == 9 ~ Likerts[1],
                                 data == 8 ~ Likerts[2],
                                 data == 7 ~ Likerts[3],
                                 data == 6 ~ Likerts[4],
                                 data == 5 ~ Likerts[5],
                                 data == 4 ~ Likerts[6],
                                 data == 3 ~ Likerts[7],
                                 data == 2 ~ Likerts[8],
                                 data == 1 ~ Likerts[9])
      } else {

        df6 <- dplyr::case_when(value == 9 ~ Likerts[1],
                                                 value == 8 ~ Likerts[2],
                                                 value == 7 ~ Likerts[3],
                                                 value == 6 ~ Likerts[4],
                                                 value == 5 ~ Likerts[5],
                                                 value == 4 ~ Likerts[6],
                                                 value == 3 ~ Likerts[7],
                                                 value == 2 ~ Likerts[8],
                                                 value == 1 ~ Likerts[9])

        df7 <- data.frame(data1$name, df6)
        names(df7) <- c("name", "value")
      }
    } else if (Level == 7) {
      if (df1 == "one") {
        df5 <- dplyr::case_when(data == 7 ~ Likerts[1],
                                data == 6 ~ Likerts[2],
                                data == 5 ~ Likerts[3],
                                data == 4 ~ Likerts[4],
                                data == 3 ~ Likerts[5],
                                data == 2 ~ Likerts[6],
                                data == 1 ~ Likerts[7])
      } else {

        df6 <- dplyr::case_when(value == 7 ~ Likerts[1],
                                                 value == 6 ~ Likerts[2],
                                                 value == 5 ~ Likerts[3],
                                                 value == 4 ~ Likerts[4],
                                                 value == 3 ~ Likerts[5],
                                                 value == 2 ~ Likerts[6],
                                                 value == 1 ~ Likerts[7])

        df7 <- data.frame(data1$name, df6)
        names(df7) <- c("name", "value")
      }
    } else if (Level == 3) {
      if (df1 == "one") {
        df5 <-     dplyr::case_when(data == 3 ~ Likerts[1],
                                    data == 2 ~ Likerts[2],
                                    data == 1 ~ Likerts[3])
      } else {

        df6 <- dplyr::case_when(value == 3 ~ Likerts[1],
                                                 value == 2 ~ Likerts[2],
                                                 value == 1 ~ Likerts[3])

        df7 <- data.frame(data1$name, df6)
        names(df7) <- c("name", "value")
      }
    } else if (Level == 2) {
      if (df1 == "one") {
        df5 <-     dplyr::case_when(data == 2 ~ Likerts[1],
                                    data == 1 ~ Likerts[2])
      } else {

        df6 <- dplyr::case_when(value == 2 ~ Likerts[1],
                                                 value == 1 ~ Likerts[2])

        df7 <- data.frame(data1$name, df6)
        names(df7) <- c("name", "value")
      }
    } else{
      if (df1 == "one") {
        df5 <-     dplyr::case_when(data == 5 ~ Likerts[1],
                                    data == 4 ~ Likerts[2],
                                    data == 3 ~ Likerts[3],
                                    data == 2 ~ Likerts[4],
                                    data == 1 ~ Likerts[5])
      } else {

        df6 <- dplyr::case_when(value == 5 ~ Likerts[1],
                                                 value == 4 ~ Likerts[2],
                                                 value == 3 ~ Likerts[3],
                                                 value == 2 ~ Likerts[4],
                                                 value == 1 ~ Likerts[5])

        df7 <- data.frame(data1$name, df6)
        names(df7) <- c("name", "value")
      }
    }
  } else {

    # Initialise the objects
    Scale <- rep(NA_character_, NROW(value))
    Likerty <- rep(NA_character_, NROW(value))
    nnb <- length(Break)

    # Evalute the items
    for (j in 1:NROW(value)) {
      for (i in 1:length(Break)) {
        if (value$value[j] <= Break[i]) {

          Scale[j] <- paste0(value$value[j], " ", Sign[i], " ", Break[i])
          Likerty[j] <- Likerts[i]

          break
        }
      }
    }

    # Remove NAs
    Likerty[is.na(Likerty)] <- Likerts[nnb]

    if (df1 == "one" & is.null(Sign)) {

      df5 <- df5

    } else if (df1 == "one" & !is.null(Sign)) {

      df5 <- data.frame(value, Likerty)

    } else {

      df8 <- data.frame(data1, Scale, Likerty)

      # Retun the new Likert
      df7 <- df8[, c(1, 4)] |>
        dplyr::group_by(name) |>
        dplyr::mutate(row = dplyr::row_number()) |>
        tidyr::pivot_wider(names_from = name, values_from = Likerty) |>
        dplyr::select(-row) |>
        tidyr::unnest(cols = tidyselect::everything())
    }
  }

  if (df1 == "one") {

    df5 <- df5

  } else {

    df5 <- df7
  }

  return(df5)
}

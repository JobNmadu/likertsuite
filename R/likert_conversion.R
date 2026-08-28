#' Convert likert items to scores
#'
#' @param data data.frame of likert items to be converted to scores
#' @param Likert A vector of likert items.
#' @param number Number indicating length of likert scores to be produced
#' @param Score Optional vector of likert scores corresponding to the likert
#'   items. This is useful were multiple items are converted to the same score.
#'    If not given, it takes the same length as `number`.
#' @param ddk Optional, indicating whether data.frame has one or many columns.
#' Defaults to TRUE, i.e., one column.
#'
#' @returns
#' @export
#'
#' @examples
likert_conversion <- function(data, Likert, number = 5, Score = NULL,
                              ddk = TRUE) {

  ddk <- ddk
  Score <- Score

  if (is.null(Score)){
    Score <- number : 1
  } else {
    Score <- Score
  }
  if (number == 9) {
    if (ddk == TRUE) {
      data <-      case_when(data  ==  Likert[1] ~ Score[1],
                             data  ==  Likert[2] ~ Score[2],
                             data  ==  Likert[3] ~ Score[3],
                             data  ==  Likert[4] ~ Score[4],
                             data  ==  Likert[5] ~ Score[5],
                             data  ==  Likert[6] ~ Score[6],
                             data  ==  Likert[7] ~ Score[7],
                             data  ==  Likert[8] ~ Score[8],
                             data  ==  Likert[9] ~ Score[9],
                             .default = 0)
    } else {
      data <- data |>
        pivot_longer(cols = everything()) |>
        mutate(value = case_when(value == Likert[1] ~ Score[1],
                                 value == Likert[2] ~ Score[2],
                                 value == Likert[3] ~ Score[3],
                                 value == Likert[4] ~ Score[4],
                                 value == Likert[5] ~ Score[5],
                                 value == Likert[6] ~ Score[6],
                                 value == Likert[7] ~ Score[7],
                                 value == Likert[8] ~ Score[8],
                                 value == Likert[9] ~ Score[9],
                                 .default = 0)) |>
        group_by(name) |>
        mutate(row = row_number()) |>
        pivot_wider(names_from = name, values_from = value) |>
        dplyr::select(-row) |>
        unnest(cols = everything())
    }
  } else if (number == 7) {
    if (ddk == TRUE) {
      data <-      case_when(data ==  Likert[1] ~ Score[1],
                             data  ==  Likert[2] ~ Score[2],
                             data  ==  Likert[3] ~ Score[3],
                             data  ==  Likert[4] ~ Score[4],
                             data  ==  Likert[5] ~ Score[5],
                             data  ==  Likert[6] ~ Score[6],
                             data  ==  Likert[7] ~ Score[7],
                             .default = 0)
    } else {
      data <- data |>
        pivot_longer(cols = everything()) |>
        mutate(value = case_when(value == Likert[1] ~ Score[1],
                                 value == Likert[2] ~ Score[2],
                                 value == Likert[3] ~ Score[3],
                                 value == Likert[4] ~ Score[4],
                                 value == Likert[5] ~ Score[5],
                                 value == Likert[6] ~ Score[6],
                                 value == Likert[7] ~ Score[7],
                                 .default = 0)) |>
        group_by(name) |>
        mutate(row = row_number()) |>
        pivot_wider(names_from = name, values_from = value) |>
        dplyr::select(-row) |>
        unnest(cols = everything())

    }
  } else if (number == 3) {
    if (ddk == TRUE) {
      data <-     case_when(data  ==  Likert[1] ~ Score[1],
                            data  ==  Likert[2] ~ Score[2],
                            data  ==  Likert[3] ~ Score[3],
                            .default = 0)
    } else {
      data <- data |>
        pivot_longer(cols = everything()) |>
        mutate(value = case_when(value == Likert[1] ~ Score[1],
                                 value == Likert[2] ~ Score[2],
                                 value == Likert[3] ~ Score[3],
                                 .default = 0)) |>
        group_by(name) |>
        mutate(row = row_number()) |>
        pivot_wider(names_from = name, values_from = value) |>
        dplyr::select(-row) |>
        unnest(cols = everything())
    }
  } else if (number == 2) {
    if (ddk == TRUE) {
      data <-     case_when(data  ==  Likert[1] ~ Score[1],
                            data  ==  Likert[2] ~ Score[2],
                            .default = 0)
    } else {
      data <- data |>
        pivot_longer(cols = everything()) |>
        mutate(value = case_when(value == Likert[1] ~ Score[1],
                                 value == Likert[2] ~ Score[2],
                                 .default = 0)) |>
        group_by(name) |>
        mutate(row = row_number()) |>
        pivot_wider(names_from = name, values_from = value) |>
        dplyr::select(-row) |>
        unnest(cols = everything())
    }
  } else{
    if (ddk == TRUE) {
      data <-     case_when(data ==  Likert[1] ~ Score[1],
                            data  ==  Likert[2] ~ Score[2],
                            data  ==  Likert[3] ~ Score[3],
                            data  ==  Likert[4] ~ Score[4],
                            data  ==  Likert[5] ~ Score[5],
                            .default = 0)
    } else {
      data <- data |>
        pivot_longer(cols = everything()) |>
        mutate(value = case_when(value == Likert[1] ~ Score[1],
                                 value == Likert[2] ~ Score[2],
                                 value == Likert[3] ~ Score[3],
                                 value == Likert[4] ~ Score[4],
                                 value == Likert[5] ~ Score[5],
                                 .default = 0)) |>
        group_by(name) |>
        mutate(row = row_number()) |>
        pivot_wider(names_from = name, values_from = value) |>
        dplyr::select(-row) |>
        unnest(cols = everything())

    }
  }
  return(data)
}

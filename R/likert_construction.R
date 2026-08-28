#' Convert numeric data to likert items.
#'
#' @param data `data.frame` of numeric data to be constructed to likert items
#' @param Likerts Vector of likert items for the construction
#' @param Sign Optional, vector of logic operators to be used for the
#' construction in the case of __double__ numeric data. Must be the same length
#'  as the `Likerts`.
#' @param Break Optional, vector of numeric breaks to be used for the
#' construction in the case of __double__ numeric data. Must be the same length
#'  as the `Likerts`.
#' @param ddl Optional, indicating whether data.frame has one or many columns.
#' Defaults to TRUE, i.e., one column.
#'
#' @returns
#' @export
#'
#' @examples
likert_construction <- function(data, Likerts, Sign = NULL, Break = NULL,
                                ddl = TRUE) {

  ddl <- ddl
  Level <- length(Break)
  Sign <- Sign
  Break <- Break
  Scale <- 0

  if (is.null(Sign) & is.null(Break)) {
    data <- data
  } else {
    for(i in 1: length(Break)) {
      Scale[i] <- paste("data", Sign[i], Break[i], sep = " ")
    }
  }

  if (is.null(Sign) & is.null(Break)) {
    if (Level == 9) {
      if (ddl == TRUE) {
        data <- case_when(data == 9 ~ Likerts[1],
                          data == 8 ~ Likerts[2],
                          data == 7 ~ Likerts[3],
                          data == 6 ~ Likerts[4],
                          data == 5 ~ Likerts[5],
                          data == 4 ~ Likerts[6],
                          data == 3 ~ Likerts[7],
                          data == 2 ~ Likerts[8],
                          data == 1 ~ Likerts[9])
      } else {
        data <- data |>
          pivot_longer(cols = everything()) |>
          mutate(value = case_when(value == 9 ~ Likerts[1],
                                   value == 8 ~ Likerts[2],
                                   value == 7 ~ Likerts[3],
                                   value == 6 ~ Likerts[4],
                                   value == 5 ~ Likerts[5],
                                   value == 4 ~ Likerts[6],
                                   value == 3 ~ Likerts[7],
                                   value == 2 ~ Likerts[8],
                                   value == 1 ~ Likerts[9])) |>
          group_by(name) |>
          mutate(row = row_number()) |>
          pivot_wider(names_from = name, values_from = value) |>
          dplyr::select(-row) |>
          unnest(cols = everything())
      }
    } else if (Level == 7) {
      if (ddl == TRUE) {
        data <- case_when(data == 7 ~ Likerts[1],
                          data == 6 ~ Likerts[2],
                          data == 5 ~ Likerts[3],
                          data == 4 ~ Likerts[4],
                          data == 3 ~ Likerts[5],
                          data == 2 ~ Likerts[6],
                          data == 1 ~ Likerts[7])
      } else {
        data <- data |>
          pivot_longer(cols = everything()) |>
          mutate(value = case_when(value == 7 ~ Likerts[1],
                                   value == 6 ~ Likerts[2],
                                   value == 5 ~ Likerts[3],
                                   value == 4 ~ Likerts[4],
                                   value == 3 ~ Likerts[5],
                                   value == 2 ~ Likerts[6],
                                   value == 1 ~ Likerts[7])) |>
          group_by(name) |>
          mutate(row = row_number()) |>
          pivot_wider(names_from = name, values_from = value) |>
          dplyr::select(-row) |>
          unnest(cols = everything())
      }
    } else if (Level == 3) {
      if (ddl == TRUE) {
        data <-     case_when(data == 3 ~ Likerts[1],
                              data == 2 ~ Likerts[2],
                              data == 1 ~ Likerts[3])
      } else {
        data <- data |>
          pivot_longer(cols = everything()) |>
          mutate(value = case_when(value == 3 ~ Likerts[1],
                                   value == 2 ~ Likerts[2],
                                   value == 1 ~ Likerts[3])) |>
          group_by(name) |>
          mutate(row = row_number()) |>
          pivot_wider(names_from = name, values_from = value) |>
          dplyr::select(-row) |>
          unnest(cols = everything())
      }
    } else if (Level == 2) {
      if (ddl == TRUE) {
        data <-     case_when(data == 2 ~ Likerts[1],
                              data == 1 ~ Likerts[2])
      } else {
        data <- data |>
          pivot_longer(cols = everything()) |>
          mutate(value = case_when(value == 2 ~ Likerts[1],
                                   value == 1 ~ Likerts[2])) |>
          group_by(name) |>
          mutate(row = row_number()) |>
          pivot_wider(names_from = name, values_from = value) |>
          dplyr::select(-row) |>
          unnest(cols = everything())
      }
    } else{
      if (ddl == TRUE) {
        data <-     case_when(data == 5 ~ Likerts[1],
                              data == 4 ~ Likerts[2],
                              data == 3 ~ Likerts[3],
                              data == 2 ~ Likerts[4],
                              data == 1 ~ Likerts[5])
      } else {
        data <- data |>
          pivot_longer(cols = everything()) |>
          mutate(value = case_when(value == 5 ~ Likerts[1],
                                   value == 4 ~ Likerts[2],
                                   value == 3 ~ Likerts[3],
                                   value == 2 ~ Likerts[4],
                                   value == 1 ~ Likerts[5])) |>
          group_by(name) |>
          mutate(row = row_number()) |>
          pivot_wider(names_from = name, values_from = value) |>
          dplyr::select(-row) |>
          unnest(cols = everything())
      }
    }
  } else {
    if (Level == 9) {
      if (ddl == TRUE) {
        data <- case_when(
          eval(str2expression(assign(Scale[1],Scale[1]))) ~ Likerts[1],
          eval(str2expression(assign(Scale[2],Scale[2]))) ~ Likerts[2],
          eval(str2expression(assign(Scale[3],Scale[3]))) ~ Likerts[3],
          eval(str2expression(assign(Scale[4],Scale[4]))) ~ Likerts[4],
          eval(str2expression(assign(Scale[5],Scale[5]))) ~ Likerts[5],
          eval(str2expression(assign(Scale[6],Scale[6]))) ~ Likerts[6],
          eval(str2expression(assign(Scale[7],Scale[7]))) ~ Likerts[7],
          eval(str2expression(assign(Scale[8],Scale[8]))) ~ Likerts[8],
          eval(str2expression(assign(Scale[9],Scale[9]))) ~ Likerts[9])
      } else {
        data <- data |>
          pivot_longer(cols = everything()) |>
          mutate(value = case_when(
            value == eval(str2expression(assign(Scale[1],Scale[1]))) ~ Likerts[1],
            value == eval(str2expression(assign(Scale[2],Scale[2]))) ~ Likerts[2],
            value == eval(str2expression(assign(Scale[3],Scale[3]))) ~ Likerts[3],
            value == eval(str2expression(assign(Scale[4],Scale[4]))) ~ Likerts[4],
            value == eval(str2expression(assign(Scale[5],Scale[5]))) ~ Likerts[5],
            value == eval(str2expression(assign(Scale[6],Scale[6]))) ~ Likerts[6],
            value == eval(str2expression(assign(Scale[7],Scale[7]))) ~ Likerts[7],
            value == eval(str2expression(assign(Scale[8],Scale[8]))) ~ Likerts[8],
            value == eval(str2expression(assign(Scale[9],Scale[9]))) ~ Likerts[9]
          )
          ) |>
          group_by(name) |>
          mutate(row = row_number()) |>
          pivot_wider(names_from = name, values_from = value) |>
          dplyr::select(-row) |>
          unnest(cols = everything())
      }
    } else if (Level == 7) {
      if (ddl == TRUE) {
        data <-      case_when(
          eval(str2expression(assign(Scale[1],Scale[1]))) ~ Likerts[1],
          eval(str2expression(assign(Scale[2],Scale[2]))) ~ Likerts[2],
          eval(str2expression(assign(Scale[3],Scale[3]))) ~ Likerts[3],
          eval(str2expression(assign(Scale[4],Scale[4]))) ~ Likerts[4],
          eval(str2expression(assign(Scale[5],Scale[5]))) ~ Likerts[5],
          eval(str2expression(assign(Scale[6],Scale[6]))) ~ Likerts[6],
          eval(str2expression(assign(Scale[7],Scale[7]))) ~ Likerts[7])
      } else {
        data <- data |>
          pivot_longer(cols = everything()) |>
          mutate(value = case_when(
            value == eval(str2expression(assign(Scale[1],Scale[1]))) ~ Likerts[1],
            value == eval(str2expression(assign(Scale[2],Scale[2]))) ~ Likerts[2],
            value == eval(str2expression(assign(Scale[3],Scale[3]))) ~ Likerts[3],
            value == eval(str2expression(assign(Scale[4],Scale[4]))) ~ Likerts[4],
            value == eval(str2expression(assign(Scale[5],Scale[5]))) ~ Likerts[5],
            value == eval(str2expression(assign(Scale[6],Scale[6]))) ~ Likerts[6],
            value == eval(str2expression(assign(Scale[7],Scale[7]))) ~ Likerts[7]
          )
          ) |>
          group_by(name) |>
          mutate(row = row_number()) |>
          pivot_wider(names_from = name, values_from = value) |>
          dplyr::select(-row) |>
          unnest(cols = everything())
      }
    } else if (Level == 3) {
      if (ddl == TRUE) {
        data <-     case_when(
          eval(str2expression(assign(Scale[1],Scale[1]))) ~ Likerts[1],
          eval(str2expression(assign(Scale[2],Scale[2]))) ~ Likerts[2],
          eval(str2expression(assign(Scale[3],Scale[3]))) ~ Likerts[3])
      } else {
        data <- data |>
          pivot_longer(cols = everything()) |>
          mutate(value = case_when(
            value == eval(str2expression(assign(Scale[1],Scale[1]))) ~ Likerts[1],
            value == eval(str2expression(assign(Scale[2],Scale[2]))) ~ Likerts[2],
            value == eval(str2expression(assign(Scale[3],Scale[3]))) ~ Likerts[3]
          )
          ) |>
          group_by(name) |>
          mutate(row = row_number()) |>
          pivot_wider(names_from = name, values_from = value) |>
          dplyr::select(-row) |>
          unnest(cols = everything())
      }
    } else if (Level == 2) {
      if (ddl == TRUE) {
        data <-     case_when(
          eval(str2expression(assign(Scale[1],Scale[1]))) ~ Likerts[1],
          eval(str2expression(assign(Scale[2],Scale[2]))) ~ Likerts[2])
      } else {
        data <- data |>
          pivot_longer(cols = everything()) |>
          mutate(value = case_when(
            value == eval(str2expression(assign(Scale[1],Scale[1]))) ~ Likerts[1],
            value == eval(str2expression(assign(Scale[2],Scale[2]))) ~ Likerts[2]
          )
          ) |>
          group_by(name) |>
          mutate(row = row_number()) |>
          pivot_wider(names_from = name, values_from = value) |>
          dplyr::select(-row) |>
          unnest(cols = everything())
      }
    } else{
      if (ddl == TRUE) {
        data <- case_when(
          eval(str2expression(assign(Scale[1],Scale[1]))) ~ Likerts[1],
          eval(str2expression(assign(Scale[2],Scale[2]))) ~ Likerts[2],
          eval(str2expression(assign(Scale[3],Scale[3]))) ~ Likerts[3],
          eval(str2expression(assign(Scale[4],Scale[4]))) ~ Likerts[4],
          eval(str2expression(assign(Scale[5],Scale[5]))) ~ Likerts[5])
      } else {
        data <- data |>
          pivot_longer(cols = everything()) |>
          mutate(value = case_when(
            value == eval(str2expression(assign(Scale[1],Scale[1]))) ~ Likerts[1],
            value == eval(str2expression(assign(Scale[2],Scale[2]))) ~ Likerts[2],
            value == eval(str2expression(assign(Scale[3],Scale[3]))) ~ Likerts[3],
            value == eval(str2expression(assign(Scale[4],Scale[4]))) ~ Likerts[4],
            value == eval(str2expression(assign(Scale[5],Scale[5]))) ~ Likerts[5]
          )
          ) |>
          group_by(name) |>
          mutate(row = row_number()) |>
          pivot_wider(names_from = name, values_from = value) |>
          dplyr::select(-row) |>
          unnest(cols = everything())
      }
    }
  }
  return(data)
}

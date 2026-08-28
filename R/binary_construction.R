#' Convert likert scores to binary data
#'
#' @param data The `data.frame` containing likert scores
#' @param cutoff The cut off score for the conversion. #' Typically should be
#'  around the median likert score.
#' @param ddf Optional which indicate if the data.frame contains more than
#' one column. Defaults to NULL, i.e., more than one.
#'
#' @returns
#' @export
#'
#' @examples
binary_construction <- function(data, cutoff, ddf = TRUE) {

  ddf <- ddf

  if (ddf == TRUE) {
    data <- data |>
      pivot_longer(cols = everything()) |>
      mutate(value = case_when(value >= cutoff    ~ 1,
                               .default = 0)) |>
      group_by(name) |>
      mutate(row = row_number()) |>
      pivot_wider(names_from = name, values_from = value) |>
      dplyr::select(-row) |>
      unnest(cols = everything())

    return(data)

  } else{
    Binary <- case_when(data >= cutoff  ~ 1,
                        .default = 0)

    return(Binary)
  }
}


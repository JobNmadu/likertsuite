#' Convert likert scores to binary data
#'
#' @param data The `data.frame` containing likert scores
#' @param cutoff The cut off score for the conversion. #' Typically should be
#'  around the median likert score.
#' @param ddf Optional which indicate if the data.frame contains more than
#' one column. Defaults to NULL, i.e., more than one.
#'
#' @returns A `vector` or a `data.frame`.
#' @export
#'
#' @examples
binary_construction <- function(data, cutoff, ddf = TRUE) {

  ddf <- ddf
  name <- 0
  value <- 0

  if (ddf == TRUE) {
    data <- data |>
      tidyr::pivot_longer(cols = tidyselect::everything(), names_to = "name",
                          values_to = "value") |>
      dplyr::mutate(value = dplyr::case_when(value >= cutoff    ~ 1,
                               .default = 0)) |>
      dplyr::group_by(name) |>
      dplyr::mutate(row = dplyr::row_number()) |>
      tidyr::pivot_wider(names_from = name, values_from = value) |>
      dplyr::select(-row) |>
      tidyr::unnest(cols = tidyselect::everything())

    return(data)

  } else{
    Binary <- dplyr::case_when(data >= cutoff  ~ 1,
                        .default = 0)

    return(Binary)
  }
}


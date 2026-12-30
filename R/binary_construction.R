#' Convert Likert scores to binary variable
#'
#' @param data The `data.frame` containing likert scores
#' @param cutoff The cut off score for the conversion. #' Typically should be
#'  around the median likert score.
#' @param ddf Optional which indicate if the data.frame contains more than
#' one column. Defaults to TRUE, i.e., more than one.
#'
#' @returns A `vector` or a `data.frame`.
#' @export binary_construction
#'
#' @examples
#' Likert <- c("Tertiary", "Secondary", "Primary", "Adult/In service",
#' "Vocational/Skills acquisition", "Qur'anic", "None")
#' Score <- c(5, 4, 3, 2, 2, 2, 0)
#' biny <- likert_conversion(states_education, Likert, 7, Score, "t")
#' binary_construction(biny, 3, ddf = TRUE)
#' binary_construction(biny$state06, 3, ddf = FALSE)
#'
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

  } else {
    Binary <- dplyr::case_when(data >= cutoff  ~ 1,
                        .default = 0)

    return(Binary)
  }
}


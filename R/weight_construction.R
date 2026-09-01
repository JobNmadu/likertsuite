#' Convert data frame of binary data to indices
#'
#' @param data `data.frame` of binary data. Must contain more than one column.
#' @param Factor The `weight` which is a numeric vector.
#'
#' @returns A `vector`.
#' @export
#'
#' @examples
#' Likert <- c("Tertiary", "Secondary", "Primary", "Adult/In service",
#' "Vocational/Skills acquisition", "Qur'anic", "None")
#' Score <- c(5, 4, 3, 2, 2, 2, 0)
#' biny <- likert_conversion(states_education, Likert, 7, Score, "t")
#' weight_construction(biny, 3)
weight_construction <- function(data, Factor) {

  Factor <- Factor
  name <- 0
  value <- 0

  data <- data |>
    tidyr::pivot_longer(cols = tidyselect::everything(), names_to = "name",
                        values_to = "value") |>
    dplyr::mutate(value = dplyr::case_when(value == 1 ~ 1/Factor,
                             .default   = 0)) |>
    dplyr::group_by(name) |>
    dplyr::mutate(row = dplyr::row_number()) |>
    tidyr::pivot_wider(names_from = name, values_from = value) |>
    dplyr::select(-row) |>
    tidyr::unnest(cols = tidyselect::everything())

  data$Index <- rowSums(data)

  return(data)
}

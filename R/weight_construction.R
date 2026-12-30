#' Convert Likert-type data to indices
#'
#' @param data `data.frame` of binary data. Ideally, the `data.frame` should
#'  contain __multiple columns__.
#' @param Factor The `weight` which is a numeric vector.
#'
#' @returns A `vector` or `data.frame`.
#' @export weight_construction
#'
#' @examples
#' Likert <- c("Tertiary", "Secondary", "Primary", "Adult/In service",
#' "Vocational/Skills acquisition", "Qur'anic", "None")
#' Score <- c(5, 4, 3, 2, 2, 2, 0)
#' biny <- likert_conversion(states_education, Likert, 7, Score, "t")
#' biny <- binary_construction(biny, 3, ddf = TRUE)
#' weight_construction(biny, 12)
#' weight_construction(biny$state08, 4)
weight_construction <- function(data, Factor) {

  Factor <- Factor
  name <- 0
  value <- 0

  if (NCOL(data) > 1) {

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

    Index <- rowSums(data)
    data <- list(data, Index)

  } else {

    data <- ifelse(data == 1, 1/Factor, 0)

  }

  return(data)
}

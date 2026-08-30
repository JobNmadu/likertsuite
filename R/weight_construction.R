#' Convert data frame of binary data to indices
#'
#' @param data `data.frame` of binary data. Must contain more than one column.
#' @param Factor The `weight` which is a numeric vector.
#'
#' @returns A `vector`.
#' @export
#'
#' @examples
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

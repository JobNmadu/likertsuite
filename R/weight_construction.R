#' Convert data frame of binary data to indices
#'
#' @param data `data.frame` of binary data. Must contain more than one column.
#' @param Factor The `weight` which is a numeric vector.
#'
#' @returns
#' @export
#'
#' @examples
weight_construction <- function(data, Factor) {

  Factor <- Factor

  data <- data |>
    pivot_longer(cols = everything()) |>
    mutate(value = case_when(value == 1 ~ 1/Factor,
                             .default   = 0)) |>
    group_by(name) |>
    mutate(row = row_number()) |>
    pivot_wider(names_from = name, values_from = value) |>
    dplyr::select(-row) |>
    unnest(cols = everything())

  data$Index <- rowSums(data)

  return(data)
}

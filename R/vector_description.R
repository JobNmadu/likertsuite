#' Description or distribution of Likert-type data
#'
#' @param data Data to be described
#' @param dataname Optional vector "name" for the data, if not given defaults to
#' __Variable__.
#' @param nature Optional indicator if data is `discrete or continuous`.
#' Defaults to NULL i.e. `discrete`. Any `string` indicate `continuous`.
#' @param nature_cut Number of `frequency class` required. Defaults to NULL
#' but must be provided if `nature` is not NULL.
#' @param nat_num Optional indicator if data is `text or numeric`.  Defaults
#'  to NULL i.e. `numeric`. Any `string` indicate `text`.
#' @param nat_fre Optional indicator if data already has `Freq` column.
#'  Defaults to NULL i.e. `Freq` column is present. Any `string`
#' indicate otherwise, i.e., `compute frequency column`.
#'
#' @importFrom Dyn4cast formattedcut
#' @importFrom dplyr mutate
#' @importFrom tidyr pivot_wider
#' @importFrom tidyr pivot_longer
#' @importFrom tidyselect everything
#' @importFrom dplyr row_number
#' @importFrom dplyr summarise
#' @importFrom dplyr across
#' @importFrom tidyr unnest_wider
#' @importFrom tidyr unnest
#' @importFrom dplyr case_when
#' @importFrom dplyr select
#' @importFrom dplyr group_by
#'
#' @returns A `data.frame`.
#' @export vector_description
#'
#' @examples
#' vector_description(states_education, nat_num = "t")
#' vector_description(states_education$state04, nat_fre = "t")
#' ddf <- data.frame(table(states_education$state07))
#' vector_description(ddf)
#' vector_description(states_income, nature = "t", nature_cut = 10)
#' vector_description(states_income$state06, nature = "t", nature_cut = 10)
#' Likert <- c("Tertiary", "Secondary", "Primary", "Adult/In service",
#' "Vocational/Skills acquisition", "Qur'anic", "None")
#' Score <- c(5, 4, 3, 2, 2, 2, 0)
#' biny <- likert_conversion(states_education, Likert, 7, Score, "t")
#' vector_description(biny, nat_fre = "t")
vector_description <- function(data, dataname = NULL, nature = NULL,
                               nature_cut = NULL, nat_num = NULL,
                               nat_fre = FALSE) {

  dataname <- dataname
  nature  <-  nature
  nature_cut <-  nature_cut
  nat_num <- nat_num
  nat_fre <- nat_fre
  Frequencies <- 0

  if (is.null(nat_num) & isFALSE(nat_fre)){

    if (is.null(dataname)){

      dataname <-c("Variable", "Frequency", "%")

    } else {

      dataname <- c(dataname, "Frequency", "%")
    }
  } else {

    if (is.null(dataname)){

      if (NCOL(data) == 1) {

        dataname <-c("Variable", "Frequency", "%")

      } else {

        dataname <- "Variable"
      }

    } else {

      dataname <- dataname
    }
  }

  if (is.null(nat_num)) {
    # nat_num is NULL

    if (isFALSE(nat_fre)) {
      # nat_fre is FALSE

      if (is.null(nature)) {
        # nature is NULL

        data$Percentage <- round(data$Freq / sum(data$Freq) * 100, 2)
        names(data) <- dataname

        data <- data[order(-data$`%`), ]
        data <- data |>
          dplyr::mutate(Rank = dplyr::row_number())

        colnames(data)[1] <- as.character(colnames(data)[1])
        total_row <- data.frame("Total", sum(data$Freq), sum(data$`%`), " ")
        names(total_row) <- c(dataname, "Rank")

        data <- rbind(data, total_row)

      } else {

        if (NCOL(data) > 1) {
          comv <- data |>
            tidyr::pivot_longer(cols = tidyselect::everything(),
                                names_to = "name",
                                values_to = "value")
          data <- comv$value
        } else {
          data <- data
        }

        # nature is NOT NULL
        fafam <- Dyn4cast::formattedcut(data, nature_cut)
        fafam <- fafam[, c(5, 2)]
        names(fafam) <- c("Class internal", "Frequency")

        fafam$Percentage <- round(fafam$Frequency / sum(fafam$Frequency) * 100, 2)
        names(fafam) <- c("Class internal", "Frequency", "%")
        fafam <- fafam[order(-fafam$`%`), ]
        fafam <- fafam |>
          dplyr::mutate(Rank = dplyr::row_number())

        fafam[is.na(fafam)] <- 0

        Mean <- round(mean(data, na.rm = TRUE), 0)
        fafam[nrow(fafam) + 1, ] <-
          c("Total", sum(fafam$Frequency), sum(fafam$`%`), " ")
        fafam[nrow(fafam) + 1, ] <- c("Mean", " ", " ", Mean)

        data <- fafam

      }
    } else {

      # nat_fre is NOT FALSE
      if (NCOL(data) == 1) {

        data <- data.frame(table(data))

        data$Percentage <- round(data$Freq / sum(data$Freq) * 100, 2)
        names(data) <- dataname
        data <- data[order(-data$`%`), ]

        data <- data |>
          dplyr::mutate(Rank = dplyr::row_number())

        colnames(data)[1] <- as.character(colnames(data)[1])

        total_row <- data.frame("Total", sum(data$Freq), sum(data$`%`), " ")
        names(total_row) <- c(dataname, "Rank")
        data <- rbind(data, total_row)

      } else {

        ttt <- data.frame(names(data), Freq = colSums(data),
                          row.names = NULL)
        colnames(ttt)[1] <- dataname

        ttt$`%` <- round(ttt$Freq / sum(ttt$Freq) * 100, 2)
        ttt <- ttt[order(-ttt$`%`), ]
        ttt <- ttt |>
          dplyr::mutate(Rank = dplyr::row_number())

        ttt[nrow(ttt) + 1, ] <- c("Total", sum(ttt$Freq), sum(ttt$`%`), " ")

        data <- ttt

      }
    }

  } else {

    # nat_num is NOT NULL
    ttt <- data.frame(data |>
                        dplyr::summarise(dplyr::across(tidyselect::everything(),
                                                       ~ list(table(.)))) |>
                        tidyr::pivot_longer(tidyselect::everything(),
                                            names_to = dataname,
                                     values_to = "Frequencies") |>
                        tidyr::unnest_wider(col = c(Frequencies)))
    ttt[is.na(ttt)] <- 0

    per_row <- c("%", round((colSums(ttt[, -1]) /
                               sum(colSums(ttt[, -1]))) * 100, 2))
    ttt$Total <- rowSums(ttt[, -1])
    total_row <- c("Total", colSums(ttt[, -1]))

    kkk <- rbind(ttt, total_row, c(per_row, 100))

    data <- kkk

  }
  return(data)
}

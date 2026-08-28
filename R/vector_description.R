#' Title
#'
#' @param data Data to be described
#' @param dataname Optional vector "name" for the data, if not given defaults to
#' __Variable__.
#' @param nature Optional indicator if data is a `numeric character or numeric`.
#' Defaults to NULL i.e. `numeric`. Any `string` indicate `numeric character`.
#' @param nature_cut Number of `frequency class` required. Defaults to NULL 
#' but must be provided if `nature` is not NULL.
#' @param nat_num Optional indicator if data is a `text or numeric`.  Defaults
#'  to NULL i.e. `numeric`. Any `string` indicate `text`. 
#' @param nat_fre Optional indicator if data already has `frequency` column or 
#' not. Defaults to NULL i.e. `frequency column` is present. Any `string` 
#' indicate otherwise i.e., `compute frequency column`. 
#'
#' @returns
#' @export
#'
#' @examples
vector_description <- function(data, dataname = NULL, nature = NULL,
                               nature_cut = NULL, nat_num = NULL, 
                               nat_fre = FALSE) {
  
  dataname <- dataname
  nature  <-  nature
  nature_cut <-  nature_cut
  nat_num <- nat_num
  nat_fre <- nat_fre
  
  if (is.null(nat_num)){
    
    if (is.null(dataname)){
      dataname <-c("Variable", "Frequency", "%") 
      
    } else {
      
      dataname <- c(dataname, "Frequency", "%")
    }
  } else {
    
    if (is.null(dataname)){
      
      dataname <- "Variable"
      
    } else {
      
      dataname <- dataname
    }
  }
  
  if (is.null(nat_num)) {
    
    if (is.null(nature)){
      
      data$Percentage <- round(data$Freq/sum(data$Freq) * 100, 2)
      names(data) <- dataname
      
      data <- data[order(-data$`%`),]
      data <- data |> 
        mutate(Rank = row_number())
      colnames(data)[1] <- as.character(colnames(data)[1])
      total_row <- data.frame("Total", sum(data$Frequency), sum(data$`%`), " ")
      names(total_row) <- c(dataname, "Rank")
      
      data <- rbind(data, total_row)
      
    } else {
      
      fafam <- formattedcut(data, nature_cut)
      fafam <- fafam[, c(5, 2)]
      names(fafam) <- c("Class internal", "Frequency")
      
      fafam$Percentage <- round(fafam$Frequency/sum(fafam$Frequency) * 100, 2)
      names(fafam) <- c("Class internal", "Frequency", "%")
      fafam <- fafam[order(-fafam$`%`),]
      fafam <- fafam |> 
      mutate(Rank = row_number())
      
      fafam[is.na(fafam)] <- 0
      
      Mean <- round(mean(data, na.rm = TRUE), 0)
      fafam[nrow(fafam) + 1, ] <- c("Mean", " ", " ", Mean)
      
      data <- fafam
    }
  } else {
    
    if (!isFALSE(nat_fre)) {
      
      ttt <- 0
      Freq = colSums(data)
      pepe <- round(Freq/sum(Freq) * 100, 2)
      ttt <- data.frame(Freq = Freq, pepe = pepe)
      names(ttt) <- c("Freq", "%")
      ttt <- ttt |>
        rownames_to_column(var = dataname)
      
      ttt <- ttt[order(-ttt$`%`),]
      ttt <-  ttt |> 
        mutate(Rank = row_number())
      
      ttt[nrow(ttt) + 1, ] <- c("Total", sum(ttt$Freq), sum(ttt$`%`), " ")
      
      data <- ttt
      
    } else {
      
      ttt <- 0
      
      ttt <- data.frame(data |>
                          summarise(across(everything(), ~ list(table(.)))) |>
                          pivot_longer(everything(), names_to = dataname,
                                       values_to = "Frequencies") |>
                          unnest_wider(col = c(Frequencies)))
      ttt[is.na(ttt)] <- 0
      
      per_row <- c("%", round((colSums(ttt[, -1])/ 
                                 sum(colSums(ttt[, -1]))) * 100, 2))
      ttt$Total <- rowSums(ttt[, -1])
      total_row <- c("Total", colSums(ttt[, -1]))
      
      kkk <- rbind(ttt, total_row, c(per_row, 100))
      
      data <- kkk
    }
  }
  return(data)
}

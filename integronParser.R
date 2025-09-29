integronParser <- function(file.path, cut.off){
  data <- read.table(file = file.path, header = TRUE)
  data$pos_beg <- as.numeric(data$pos_beg)
  data$pos_end <- as.numeric(data$pos_end)
  identifiers <- unique(data$ID_replicon)
  cat('Number of sequences: ', length(identifiers), '\n')
  table.output <- data.frame()
  for(a in 1:length(identifiers)){
    cat(' Processing replicon: ', identifiers[a], '\n')
    data.intermediate <- data[data$ID_replicon == identifiers[a],]
    space <- c(0)
    for (i in 1:nrow(data.intermediate)-1){
      space <- c(space,
                 data.intermediate[i+1,'pos_beg'] - data.intermediate[i,'pos_end'])
      
    }
    
    data.intermediate$ID_integron <- paste0('integron_', 
                                            sprintf("%03d", 
                                                    cumsum(c(TRUE, 
                                                             space[-1] > cut.off))))
    
    table.output <- rbind(table.output, data.intermediate)
  }
  return(table.output)
}

library(tidyverse)
library(vistime)
library(timevis)


infA_timeline <-  data.frame(id = c(1:5), 
                             content = c("H1N1" , "H2N2" , "H3N2" , "H1N1" , "H3N2"),
                             start = c("1918-01-01" , "1957-01-01" , "1968-01-01" , "2009-01-01" , "2024-01-01"),
                             end = c("1957-01-01" , "1968-01-01" , "2009-01-01" , "2024-01-01" , "2050-01-01")
                             )

timevis(infA_timeline,
        showZoom = FALSE,
        fit = TRUE
        )

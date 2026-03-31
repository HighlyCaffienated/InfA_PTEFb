library(tidyverse)
library(janitor)
library(datawizard)

#cleaning up the data
cycT1 <- read.csv("cycT1" , header = F) 
cycT1 <- data_rotate(cycT1)
cycT1 <- row_to_names(cycT1 , row_number = 1 , remove_row = TRUE)
cycT1 <- cycT1[-c(4)]
#add a row for position
cycT1$Position <- as.vector(seq(1 , 825))
cycT1$Conservation <- as.numeric(cycT1$Conservation)
cycT1$Consensus <- as.numeric(cycT1$Consensus)
cycT1[is.na(cycT1)] <- 0


#make the graphs, use Consensus (agreement between sequences) not Conservation (maintenance of biochemical properties between sequences)
ggplot(cycT1 , aes(x = Position , y = Consensus))+
  geom_col()+
  stat_smooth(method = lm , se = F)+
  ggtitle("Cyclin T1 Sequence Consensus")

#line slope is Y=-0.0187648X+84.7196

#mean consensus values for the whole sequence, and susbets
cycT1_meanconsensus <- mean(cycT1$Consensus)

cycT1_NTD_meanconsensus <- mean(cycT1$Consensus[c(1:242)]) #up to the chicken insert (stop at 242)

cycT1_CTD_meanconsensus <- mean(cycT1$Consensus[c(304:825)]) #after the chicken insert (start at 304)






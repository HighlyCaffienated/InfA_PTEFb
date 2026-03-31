library(tidyverse)
library(janitor)
library(datawizard)


#cleaning up the data
CDK9 <- read.csv("CDK9" , header = F) 
CDK9 <- data_rotate(CDK9)
CDK9 <- row_to_names(CDK9 , row_number = 1 , remove_row = TRUE)
CDK9 <- CDK9[-c(4)]
CDK9$Position <- as.integer(seq(1:373))
CDK9$Conservation <- as.numeric(CDK9$Conservation)
CDK9$Consensus <- as.numeric(CDK9$Consensus)
CDK9[is.na(CDK9)] <- 0

#make the graphs, use Consensus (agreement between sequences) not Conservation (maintenance of biochemical properties between sequences)
ggplot(CDK9 , aes(x = Position , y = Consensus))+
  geom_col()+
  stat_smooth(method = lm , se = F)+
  ggtitle("CKD9 Sequence Consensus")

#line slope is Y=-0.0205154X+100.566

CDK9_meanconsensus <- mean(CDK9$Consensus)

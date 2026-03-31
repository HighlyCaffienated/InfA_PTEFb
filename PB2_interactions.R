library(tidyverse)
library(readxl)

pb2_int <- read_xlsx("pb2_interfaces.xlsx")
pb2_int$hilite <- 0

#18 generated models
#goal is to locate interfaces present in >50% of interfaces, so filter by >9
pb2_int$hilite[pb2_int$Position[pb2_int$Interfaces > 9]] = 1

#List of cyclin pb2 residues that fall at or above the 50% threshold 
pb2_int_filtered <- pb2_int$Position[pb2_int$hilite == 1]

ggplot(pb2_int , aes(x = Position , y = Interfaces , fill=factor(hilite)))+
  geom_col()+
  ylab("Interactions")+
  ggtitle("Predicted interaction sites on PB2")+
  scale_fill_manual(values = c("grey40" , "red"))+
  guides(fill = FALSE)

#n terminal and c terminal interactions
PB2_Nter_interactions <- sum(pb2_int$Interfaces[pb2_int$Position[1:379]])
PB2_Cter_interactions <- sum(pb2_int$Interfaces[pb2_int$Position[380:759]])
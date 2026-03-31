library(tidyverse)
library(readxl)

T1_int <- read_excel("cycT1_interfaces.xlsx")
T1_int$hilite <- 0

#18 generated models
#goal is to locate interfaces present in >50% of interfaces, so filter by >9
T1_int$hilite[T1_int$Position[T1_int$Both > 9]] = 1

#List of cyclin T1 residues that fall at or above the 50% threshold 
T1_int_filtered <- T1_int$Position[T1_int$hilite == 1]

#both avian and mammalian contacts combined
ggplot(T1_int , aes(x = Position , y = Both , fill=factor(hilite)))+
  geom_col()+
  ylab("Interactions")+
  ggtitle("Predicted interaction sites on cyclin T1")+
  scale_fill_manual(values = c("grey40" , "red"))+
  guides(fill = FALSE)


#number of predicted reisdues in N terminal
T1_Nter_interactions <- sum(T1_int$Both[T1_int$Position[1:363]])

#number of predicted resides in C terminal
T1_Cter_interactions <- sum(T1_int$Both[T1_int$Position[363:726]])

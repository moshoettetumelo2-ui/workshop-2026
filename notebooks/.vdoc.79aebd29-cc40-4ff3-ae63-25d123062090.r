#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
library(tidyverse)
library(here)
#
#
#
#
#
3 + 5 + 10
10 * (5 + 1)
2 ** 10
#** is
64 / 2 + 2
64 / (2 + 2)
#
#
#
#
#
table_02 <- read_csv(here(
  "data/instructional_dataset/02_visit_clinical_measurements_UKZN_workshop_2023.csv"))

table_02

glimpse(table_02)
#
#
#
#
#
table_02$nugent_score
mean(table_02$crp_blood, na.rm = TRUE)
crp_mean <- mean(table_02$crp_blood, na.rm = TRUE)
crp_mean
#
#
#
#
#
#
#
# your code here
#
#
#
#
#
# your code here
#
#
#
#
#
#
#
#
#
#

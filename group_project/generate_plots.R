library(tidyverse)

ids <- read_csv("../data/group_b_menstruation/00_sample_ids_period.csv")

# Plot 1: Samples by contraceptive use
p1 <- ggplot(ids, aes(x = arm, fill = arm)) +
  geom_bar() +
  labs(
    title = "Number of samples by contraceptive use",
    x = "Contraceptive use",
    y = "Number of samples"
  ) +
  theme_minimal()

ggsave("plot_contraceptive_overall.png", p1, width = 6, height = 4)

# Plot 2: Samples by contraceptive use and menstrual phase
p2 <- ggplot(ids, aes(x = arm, fill = arm)) +
  geom_bar() +
  facet_wrap(~ time_point) +
  labs(
    title = "Samples by contraceptive use and menstrual phase",
    x = "Contraceptive use",
    y = "Number of samples"
  ) +
  theme_minimal()

ggsave("plot_contraceptive_by_phase.png", p2, width = 8, height = 5)

cat("Plots saved successfully!\n")
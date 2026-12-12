# Analysis.R - SAT Math scores by gender (2005-2015)

library(tidyverse)

# load the dataset
df <- read.csv("school_scores.csv")

# pull out male and female math scores and reshape for ggplot
math_data <- df %>%
  select(Male = Gender.Male.Math, Female = Gender.Female.Math) %>%
  pivot_longer(cols = c(Male, Female), names_to = "Gender", values_to = "Score")

math_data <- factor(math_data, levels = c("Male", "Female"))

# basic summary stats
math_data %>%
  group_by(Gender) %>%
  summarise(
    n = n(),
    mean_score = mean(Score),
    sd_score = sd(Score),
    median_score = median(Score),
    iqr_score = IQR(Score)
  ) %>%
  print()

# boxplot for main RQ
box_plot <- ggplot(math_data, aes(x = Gender, y = Score, fill = Gender)) +
  geom_boxplot(alpha = 0.7, width = 0.5) +
  scale_fill_manual(values = c("Male" = "steelblue", "Female" = "salmon")) +
  labs(
    title = "State-Level SAT Mathematics Scores by Gender (2005-2015)",
    x = "Gender",
    y = "SAT Math Score (points)",
    fill = "Gender"
  ) +
  theme_minimal()

ggsave("boxplot_gender_math.png", box_plot, width = 7, height = 5)

# histogram to check score distributions
hist_plot <- ggplot(math_data, aes(x = Score, fill = Gender)) +
  geom_histogram(binwidth = 15, alpha = 0.6, position = "identity", color = "white") +
  scale_fill_manual(values = c("Male" = "steelblue", "Female" = "salmon")) +
  labs(
    title = "Distribution of SAT Mathematics Scores by Gender (2005-2015)",
    x = "SAT Math Score (points)",
    y = "Frequency (State-Year Records)",
    fill = "Gender"
  ) +
  theme_minimal()

ggsave("histogram_gender_math.png", hist_plot, width = 7, height = 5)

# normality check using Shapiro-Wilk
shapiro.test(df.Male.Math)
shapiro.test(df.Female.Math)

# data is not normal, so run Wilcoxon rank-sum test
test_res <- wilcox.test(Score ~ Gender, data = math_data)
print(test_res)

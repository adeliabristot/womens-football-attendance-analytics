# BEYOND THE GAME
# Portfolio Visualizations
# Author: Adélia Bristot

source("01_data_cleaning.R")

library(randomForest)

set.seed(42)

# Visual identity

navy <- "#153B50"
teal <- "#2A9D8F"
coral <- "#E76F51"

dir.create("visualizations", showWarnings = FALSE)

# 1. Attendance growth by season

season_mean <- aggregate(
  attendance ~ season,
  data = wsl_cleaned,
  FUN = mean
)

season_median <- aggregate(
  attendance ~ season,
  data = wsl_cleaned,
  FUN = median
)

png(
  "visualizations/01_attendance_growth.png",
  width = 1800, height = 1000, res = 180
)

par(mar = c(5, 5, 4, 2))

plot(
  seq_len(nrow(season_mean)),
  season_mean$attendance,
  type = "o",
  lwd = 3,
  pch = 19,
  col = teal,
  xaxt = "n",
  ylim = c(0, 8500),
  xlab = "Season",
  ylab = "Spectators per Match",
  main = "WSL Attendance Growth",
  bty = "n"
)

lines(
  seq_len(nrow(season_median)),
  season_median$attendance,
  type = "o",
  col = coral,
  lwd = 3,
  pch = 19
)

axis(
  1,
  at = seq_len(nrow(season_mean)),
  labels = season_mean$season
)

legend(
  "topleft",
  legend = c("Mean", "Median"),
  col = c(teal, coral),
  lwd = 3,
  pch = 19,
  bty = "n"
)

dev.off()


# 2. Attendance distribution

png(
  "visualizations/02_attendance_distribution.png",
  width = 1800, height = 1000, res = 180
)

par(mar = c(5, 5, 4, 2))

hist(
  wsl_cleaned$attendance,
  breaks = 30,
  col = teal,
  border = "white",
  main = "Distribution of WSL Match Attendance",
  xlab = "Spectators per Match",
  ylab = "Number of Matches"
)

abline(
  v = mean(wsl_cleaned$attendance),
  col = coral,
  lwd = 3,
  lty = 2
)

abline(
  v = median(wsl_cleaned$attendance),
  col = navy,
  lwd = 3,
  lty = 2
)

legend(
  "topright",
  legend = c("Mean", "Median"),
  col = c(coral, navy),
  lwd = 3,
  lty = 2,
  bty = "n"
)

dev.off()


# 3. Attendance by club

club_mean <- aggregate(
  attendance ~ home_team_id,
  data = wsl_cleaned,
  FUN = mean
)

club_names <- wsl_cleaned[
  order(wsl_cleaned$date, decreasing = TRUE),
  c("home_team_id", "home_team_name")
]

club_names <- club_names[
  !duplicated(club_names$home_team_id),
]

club_mean <- merge(
  club_mean,
  club_names,
  by = "home_team_id"
)

club_mean <- club_mean[
  order(club_mean$attendance),
]

png(
  "visualizations/03_club_attendance.png",
  width = 2000, height = 1400, res = 180
)

par(mar = c(5, 12, 4, 3))

barplot(
  club_mean$attendance,
  names.arg = club_mean$home_team_name,
  horiz = TRUE,
  las = 1,
  col = teal,
  border = NA,
  main = "Average Home Attendance by Club",
  xlab = "Average Spectators per Match",
  cex.names = 0.8
)

dev.off()


# 4. Predictive model comparison
# Results from the chronological test dataset

model_errors <- matrix(
  c(5269.257, 10263.728,
    6438.479, 8466.471,
    4761.984, 7100.201),
  nrow = 2
)

png(
  "visualizations/04_model_comparison.png",
  width = 1800, height = 1100, res = 180
)

par(mar = c(5, 5, 4, 2))

bp <- barplot(
  model_errors,
  beside = TRUE,
  names.arg = c(
    "Baseline",
    "Linear Regression",
    "Random Forest"
  ),
  col = c(teal, navy),
  border = NA,
  ylim = c(0, 13000),
  main = "Predictive Model Performance",
  ylab = "Prediction Error (Spectators)"
)

text(
  bp,
  model_errors,
  labels = format(
    round(model_errors),
    big.mark = ","
  ),
  pos = 3,
  cex = 0.8
)

legend(
  "topright",
  legend = c("MAE", "RMSE"),
  fill = c(teal, navy),
  bty = "n",
  horiz = TRUE
)

dev.off()


# 5. Actual vs predicted attendance

features <- c(
  "season_year",
  "month",
  "is_weekend",
  "home_recent_form",
  "away_recent_form",
  "home_historical_attendance"
)

model_data <- wsl_cleaned[
  , c("attendance", features)
]

latest_season <- max(model_data$season_year)

train <- model_data[
  model_data$season_year < latest_season,
]

test <- model_data[
  model_data$season_year == latest_season,
]

# Missing-value imputation using training data only

for (variable in features) {

  if (is.numeric(train[[variable]])) {

    training_median <- median(
      train[[variable]],
      na.rm = TRUE
    )

    train[[variable]][
      is.na(train[[variable]])
    ] <- training_median

    test[[variable]][
      is.na(test[[variable]])
    ] <- training_median
  }
}

set.seed(42)

rf_model <- randomForest(
  attendance ~ .,
  data = train,
  ntree = 500,
  mtry = 2,
  nodesize = 5
)

rf_predictions <- predict(
  rf_model,
  newdata = test
)

plot_limit <- max(
  c(test$attendance, rf_predictions)
)

png(
  "visualizations/05_actual_vs_predicted.png",
  width = 1500, height = 1300, res = 180
)

par(mar = c(5, 5, 4, 2))

plot(
  test$attendance,
  rf_predictions,
  pch = 19,
  col = adjustcolor(teal, alpha.f = 0.65),
  xlim = c(0, plot_limit),
  ylim = c(0, plot_limit),
  xlab = "Actual Attendance",
  ylab = "Predicted Attendance",
  main = "Random Forest: Actual vs Predicted",
  bty = "n",
  asp = 1
)

abline(
  a = 0,
  b = 1,
  col = coral,
  lwd = 2,
  lty = 2
)

legend(
  "topleft",
  legend = "Perfect Prediction",
  col = coral,
  lwd = 2,
  lty = 2,
  bty = "n"
)

dev.off()

cat("All five visualizations exported successfully.\n")

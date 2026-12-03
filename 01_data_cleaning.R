# Women's Football Attendance Analytics
# Step 1: Data Import and Initial Exploration

# Import datasets
matches <- read.csv("data/raw/ewf_matches.csv")
appearances <- read.csv("data/raw/ewf_appearances.csv")
standings <- read.csv("data/raw/ewf_standings.csv")

# Check dataset dimensions
print(dim(matches))
print(dim(appearances))
print(dim(standings))

# Explore the matches dataset
print(head(matches))
str(matches)
print(summary(matches))

# Check missing values by column
print(colSums(is.na(matches)))

# Step 2: Data Cleaning

# Convert attendance from character to numeric
matches$attendance <- as.numeric(
  gsub(",", "", matches$attendance)
)

# Convert match date to Date format
matches$date <- as.Date(matches$date, format = "%Y-%m-%d")

# Check duplicate match IDs
print(sum(duplicated(matches$match_id)))

# Filter Women's Super League (first division)
wsl <- subset(matches, tier == 1)

# Check attendance availability by season
print(table(wsl$season, is.na(wsl$attendance)))

# Calculate missing attendance percentage
print(mean(is.na(wsl$attendance)) * 100)

# Check attendance distribution
print(summary(wsl$attendance))

# Step 3: Feature Engineering

# Sort matches chronologically
wsl <- wsl[order(wsl$date, wsl$match_id), ]

# Extract calendar features
wsl$season_year <- as.integer(substr(wsl$season, 1, 4))

wsl$month <- as.integer(format(wsl$date, "%m"))

wsl$day_of_week <- factor(
  as.POSIXlt(wsl$date)$wday,
  levels = 0:6,
  labels = c("Sunday", "Monday", "Tuesday",
             "Wednesday", "Thursday", "Friday",
             "Saturday")
)

# Identify weekend matches
wsl$is_weekend <- ifelse(
  wsl$day_of_week %in% c("Saturday", "Sunday"),
  1, 0
)

# Select seasons with complete attendance data
wsl_model <- subset(
  wsl,
  season_year >= 2021 & season_year <= 2024
)

# Validate new variables
print(dim(wsl_model))
print(table(wsl_model$season))
print(table(wsl_model$day_of_week))
print(table(wsl_model$is_weekend))
print(summary(wsl_model$attendance))

# Check missing values
print(colSums(is.na(wsl_model)))

# Step 4: Advanced Feature Engineering

# Calculate points earned in each match
wsl$home_points <- ifelse(
  wsl$home_team_win == 1, 3,
  ifelse(wsl$draw == 1, 1, 0)
)

wsl$away_points <- ifelse(
  wsl$away_team_win == 1, 3,
  ifelse(wsl$draw == 1, 1, 0)
)

# Function to calculate recent team form
recent_form <- function(team_id, match_date) {

  history <- wsl[
    wsl$date < match_date &
    (wsl$home_team_id == team_id |
     wsl$away_team_id == team_id), ]

  if (nrow(history) == 0) return(NA_real_)

  history$points <- ifelse(
    history$home_team_id == team_id,
    history$home_points,
    history$away_points
  )

  mean(tail(history$points, 5))
}

# Function to calculate historical home attendance
historical_attendance <- function(team_id, match_date) {

  history <- wsl[
    wsl$date < match_date &
    wsl$home_team_id == team_id &
    !is.na(wsl$attendance), ]

  if (nrow(history) == 0) return(NA_real_)

  mean(tail(history$attendance, 5))
}

# Apply functions to each match
wsl_model$home_recent_form <- mapply(
  recent_form,
  wsl_model$home_team_id,
  wsl_model$date
)

wsl_model$away_recent_form <- mapply(
  recent_form,
  wsl_model$away_team_id,
  wsl_model$date
)

wsl_model$home_historical_attendance <- mapply(
  historical_attendance,
  wsl_model$home_team_id,
  wsl_model$date
)

# Validate engineered features
print(summary(wsl_model[, c(
  "home_recent_form",
  "away_recent_form",
  "home_historical_attendance"
)]))

print(colSums(is.na(wsl_model)))

# Step 5: Final Dataset Preparation

# Select relevant variables
selected_columns <- c(
  "match_id",
  "date",
  "season",
  "season_year",
  "home_team_id",
  "home_team_name",
  "away_team_id",
  "away_team_name",
  "attendance",
  "month",
  "day_of_week",
  "is_weekend",
  "home_recent_form",
  "away_recent_form",
  "home_historical_attendance"
)

wsl_cleaned <- wsl_model[, selected_columns]

# Final quality checks
stopifnot(!anyDuplicated(wsl_cleaned$match_id))
stopifnot(!anyNA(wsl_cleaned$attendance))
stopifnot(all(wsl_cleaned$attendance >= 0))

# Calculate missing values and percentages
missing_summary <- data.frame(
  variable = names(wsl_cleaned),
  missing_count = colSums(is.na(wsl_cleaned)),
  missing_percent = round(
    colMeans(is.na(wsl_cleaned)) * 100, 2
  )
)

print(missing_summary)

# Export cleaned dataset
write.csv(
  wsl_cleaned,
  "data/cleaned/wsl_attendance_cleaned.csv",
  row.names = FALSE,
  na = ""
)

# Confirm export
print(dim(wsl_cleaned))

print(file.exists(
  "data/cleaned/wsl_attendance_cleaned.csv"
))

# Step 6: Data Dictionary

data_dictionary <- data.frame(
  variable = names(wsl_cleaned),

  description = c(
    "Unique match identifier",
    "Date of the match",
    "Competition season",
    "Starting year of the season",
    "Unique home club identifier",
    "Home club name",
    "Unique away club identifier",
    "Away club name",
    "Number of spectators attending the match",
    "Calendar month of the match",
    "Day of the week",
    "Weekend match indicator",
    "Average points in up to five previous WSL matches for the home team",
    "Average points in up to five previous WSL matches for the away team",
    "Average attendance across up to five previous home WSL matches with recorded attendance"
  ),

  type = c(
    "Identifier", "Date", "Categorical",
    "Integer", "Categorical", "Categorical",
    "Categorical", "Categorical", "Integer",
    "Categorical", "Categorical", "Binary",
    "Numeric", "Numeric", "Numeric"
  ),

  units = c(
    "ID", "YYYY-MM-DD", "Season", "Year",
    "ID", "Club name", "ID", "Club name",
    "Spectators", "Month (1-12)", "Weekday",
    "0 or 1", "Points per match",
    "Points per match", "Spectators per match"
  ),

  source = c(
    rep("EWF Database - ewf_matches.csv", 9),
    rep("Derived from match date", 3),
    rep("Derived from historical match results", 2),
    "Derived from historical home attendance"
  ),

  missing_count = colSums(is.na(wsl_cleaned)),

  missing_percent = round(
    colMeans(is.na(wsl_cleaned)) * 100, 2
  )
)

# Export data dictionary
write.csv(
  data_dictionary,
  "docs/data_dictionary.csv",
  row.names = FALSE
)

print(file.exists("docs/data_dictionary.csv"))

# Step 7: Categorical Value Labels

categorical_variables <- c(
  "season",
  "season_year",
  "home_team_id",
  "home_team_name",
  "away_team_id",
  "away_team_name",
  "month",
  "day_of_week",
  "is_weekend"
)

value_labels <- do.call(rbind, lapply(
  categorical_variables, function(v) {

    values <- sort(unique(wsl_cleaned[[v]]))
    labels <- as.character(values)

    if (v == "month") {
      labels <- month.name[as.integer(values)]
    }

    if (v == "is_weekend") {
      labels <- ifelse(values == 1, "Weekend", "Weekday")
    }

    if (v %in% c("home_team_id", "away_team_id")) {
      name_col <- sub("_id$", "_name", v)

      labels <- sapply(values, function(id) {
        paste(sort(unique(
          wsl_cleaned[[name_col]][wsl_cleaned[[v]] == id]
        )), collapse = " / ")
      })
    }

    data.frame(
      variable = v,
      value = as.character(values),
      label = labels
    )
  }
))

write.csv(
  value_labels,
  "docs/categorical_value_labels.csv",
  row.names = FALSE
)

print(file.exists("docs/categorical_value_labels.csv"))
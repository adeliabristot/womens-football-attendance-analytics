# Data Source and Collection

## Project

Beyond the Game: Predicting and Sustaining Attendance Growth in the Women's Super League

**Author:** Adélia Bristot

## Data Source

- Dataset: The English Women's Football (EWF) Database
- Platform: GitHub
- Source: https://github.com/probjects/ewf-database
- License: Creative Commons Attribution-ShareAlike 4.0 International (CC BY-SA 4.0)

## Data Collection

According to the original database documentation, the data was collected from multiple online sources and cross-referenced to verify accuracy. Internal consistency checks were also performed across the match, team appearance, and season standings datasets.

The database covers the first division of English women's football since 2011 and the second division since 2014.

The original files contain:

- ewf_matches.csv: 2,540 match records.
- ewf_appearances.csv: 5,080 team appearance records.
- ewf_standings.csv: 281 season standings records.

## Selected Sample

The predictive analysis focuses on the Women's Super League from the 2021/22 through the 2024/25 season.

These four seasons were selected because they contain complete attendance records, providing a consistent sample of 528 matches. The cleaned dataset contains 15 variables, including seven derived features.

## Data Preparation

Data cleaning and feature engineering were performed using R in Visual Studio Code.

The preparation process included:

- Converting attendance into numeric values.
- Converting match dates into the appropriate date format.
- Checking for duplicate match identifiers.
- Filtering the first division and selected seasons.
- Creating calendar-based variables.
- Calculating recent team performance and historical home attendance using only information available before each match.
- Removing post-match variables that could introduce data leakage.

Missing attendance values were not replaced with zero. Missing values in engineered predictors were retained and documented for appropriate treatment during model development.

## Data Coverage and Limitations

The dataset represents recorded match attendance, participating clubs, match dates, competition seasons, and match results.

However, it does not directly represent:

- Stadium capacity and venue changes.
- Ticket prices and promotional campaigns.
- Marketing expenditure.
- Television broadcasting arrangements.
- Weather conditions.
- Fan demographics or individual purchasing behavior.
- Potential demand beyond actual stadium attendance.

These limitations are particularly important because historical attendance may reflect differences in investment, infrastructure, and accessibility rather than actual consumer interest.

The original database contains 46.77% missing attendance values, while the selected modeling period contains no missing target values.

Consequently, the findings should not automatically be generalized to earlier seasons, lower divisions, or women's football leagues in other countries.

## Attribution and License

This project uses and adapts data from The English Women's Football (EWF) Database:

https://github.com/probjects/ewf-database

The adapted dataset is distributed under the Creative Commons Attribution-ShareAlike 4.0 International license.

https://creativecommons.org/licenses/by-sa/4.0/

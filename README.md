# Beyond the Game

### Predicting and Sustaining Attendance Growth in the Women's Super League

![R](https://img.shields.io/badge/R-276DC3?style=flat-square&logo=r&logoColor=white)
![Quarto](https://img.shields.io/badge/Quarto-39729E?style=flat-square)
![Machine Learning](https://img.shields.io/badge/Machine%20Learning-2A9D8F?style=flat-square)
![Sports Analytics](https://img.shields.io/badge/Sports%20Analytics-153B50?style=flat-square)

## Project Overview

How can football clubs use data analytics not only to predict stadium attendance, but also to increase it?

Beyond the Game is a Sports Business Analytics project that investigates attendance patterns in the English Women's Super League (WSL), evaluates predictive machine learning models, and translates analytical findings into actionable commercial strategies.

Developed as part of my Master's in Business Analytics at Tennessee Wesleyan University, this project combines data science, sport management, and strategic decision-making.

## Project Highlights

| Metric                          |        Result |
| ------------------------------- | ------------: |
| Matches analyzed                |           528 |
| Seasons covered                 |             4 |
| Variables                       |            15 |
| Attendance growth               |       +243.1% |
| Final-season attendance decline |         -9.5% |
| Best-performing model           | Random Forest |
| RMSE reduction vs. baseline     |         30.8% |

## Business Problem

The rapid growth of women's football creates significant commercial opportunities. However, record-breaking crowds do not necessarily translate into consistent attendance or long-term financial sustainability.

**Research question:** How can Women's Super League clubs use historical match data to predict stadium attendance and develop strategies to sustain audience growth?

### Target Decision Makers

- Commercial Directors
- Marketing Managers
- League Executives
- Stadium Operations Managers

## Dataset

The project uses publicly available historical match data from the [English Women's Football Database](https://github.com/probjects/ewf-database).

The original match dataset contains 2,540 records. After filtering for WSL matches and selecting seasons with complete attendance reporting, the final analytical dataset contains:

- 528 matches
- 15 variables
- Four seasons: 2021/22 to 2024/25
- 132 matches per season

### Feature Engineering

Additional variables were created to capture information available before each match:

- Season and calendar month
- Day of the week and weekend classification
- Recent home and away team performance
- Historical home attendance

Rolling historical features were constructed using previous matches to avoid incorporating future information into predictions.

## Tools and Technical Skills

| Area                 | Tools and Methods                                     |
| -------------------- | ----------------------------------------------------- |
| Programming          | R                                                     |
| Documentation        | Quarto                                                |
| Data Preparation     | Cleaning, validation, missing-value assessment        |
| Feature Engineering  | Rolling historical averages                           |
| Exploratory Analysis | Descriptive statistics and correlation analysis       |
| Machine Learning     | Multiple Linear Regression and Random Forest          |
| Model Evaluation     | MAE, RMSE and R-squared                               |
| Data Visualization   | Statistical charts and executive visualizations       |
| Business Analytics   | Strategic recommendations, scenario analysis and KPIs |

## Analytical Framework

### 1. Descriptive Analytics

Understand historical attendance trends, audience distribution, differences between clubs, and scheduling patterns.

### 2. Predictive Analytics

Develop and evaluate machine learning models capable of estimating stadium attendance using historical match information.

### 3. Prescriptive Analytics

Translate analytical findings into commercial strategies focused on audience acquisition, supporter retention, operational planning, and sustainable growth.

## Key Findings

### Rapid growth does not guarantee sustainability

Average attendance increased by 243.1% between the first and final seasons. However, attendance declined by 9.5% in 2024/25.

| Season  | Mean Attendance | Median Attendance |
| ------- | --------------: | ----------------: |
| 2021/22 |           1,943 |             1,349 |
| 2022/23 |           5,387 |             2,966 |
| 2023/24 |           7,366 |             3,414 |
| 2024/25 |           6,665 |             3,070 |

![WSL Attendance Growth](visualizations/01_attendance_growth.png)

### The average does not tell the whole story

Across the analytical sample:

- Mean attendance: 5,340
- Median attendance: 2,553
- Minimum attendance: 242
- Maximum attendance: 60,160

Exceptional high-attendance fixtures substantially influence the overall average, highlighting the importance of differentiated commercial strategies.

![Attendance Distribution](visualizations/02_attendance_distribution.png)

### Different clubs, different commercial realities

Attendance varies substantially across WSL clubs, highlighting the need for club-specific commercial and audience development strategies.

![Average Home Attendance by Club](visualizations/03_club_attendance.png)

### Scheduling alone is not a solution

Weekend matches attracted 23.7% higher average attendance than weekday matches. However, median attendance differed by only 32 spectators.

These findings do not establish a causal relationship between weekend scheduling and higher attendance.

## Predictive Modeling

Three forecasting approaches were evaluated:

- Historical Mean Baseline
- Multiple Linear Regression
- Random Forest Regression (500 decision trees)

### Model Validation

A chronological 75/25 split was used:

| Dataset  | Period          | Matches |
| -------- | --------------- | ------: |
| Training | 2021/22–2023/24 |     396 |
| Testing  | 2024/25         |     132 |

A complementary seeded random split was also conducted to evaluate model performance under an alternative validation strategy.

### Model Performance

| Model                    |       MAE |      RMSE | R-squared |
| ------------------------ | --------: | --------: | --------: |
| Historical Mean Baseline |     5,269 |    10,264 |    -0.031 |
| Linear Regression        |     6,438 |     8,466 |     0.299 |
| **Random Forest**        | **4,762** | **7,100** | **0.507** |

![Predictive Model Performance](visualizations/04_model_comparison.png)

Random Forest achieved the strongest performance, reducing MAE by 9.6% and RMSE by 30.8% compared with the historical mean baseline.

Historical home attendance emerged as the most important predictor according to permutation importance.

Despite these improvements, substantial forecasting uncertainty remains. The model should therefore support managerial decisions rather than replace them.

![Actual vs Predicted Attendance](visualizations/05_actual_vs_predicted.png)

## Business Recommendations

1. Develop fixture-specific commercial strategies.
2. Convert occasional spectators into regular supporters.
3. Integrate attendance forecasts into matchday planning.
4. Establish standardized commercial data collection.
5. Test marketing interventions and measure their incremental impact.

### Proposed Business Impact

A 12-month pilot program is recommended to evaluate these strategies.

| KPI                              | Proposed Target      |
| -------------------------------- | -------------------- |
| Average attendance               | +5%                  |
| Median attendance                | +5%                  |
| Repeat spectator attendance rate | +5 percentage points |
| Forecasting MAE                  | -15%                 |

A 5% attendance increase would represent approximately 44,000 additional admissions across a comparable 132-match season.

These figures represent illustrative management targets, not empirically validated predictions of intervention outcomes.

## Limitations and Ethical Considerations

Important variables were unavailable in the original dataset, including:

- Stadium capacity
- Venue selection
- Ticket prices
- Advance ticket sales
- Marketing expenditure
- Promotional campaigns

Historical attendance also reflects previous investment decisions, media exposure, accessibility, and institutional support.

Using historical attendance to justify reduced investment could reinforce existing inequalities in women's football.

Responsible analytics should recognize the difference between realized attendance and potential demand.

## Project Deliverables

- [Data Cleaning Script](01_data_cleaning.R)
- [Analytical Report](02_attendance_analysis.pdf)
- [Data Visualizations](03_data_visualizations.pdf)
- [Executive Business Report](04_Report_Submission.pdf)
- [Executive Presentation](05_Slide_Deck_Submission.pptx)

## Repository Structure

```text
womens-football-attendance-analytics/
├── data/
│   ├── raw/
│   └── cleaned/
├── docs/
├── visualizations/
│   ├── 01_attendance_growth.png
│   ├── 02_attendance_distribution.png
│   ├── 03_club_attendance.png
│   ├── 04_model_comparison.png
│   └── 05_actual_vs_predicted.png
├── 01_data_cleaning.R
├── 02_attendance_analysis.qmd
├── 02_attendance_analysis.html
├── 02_attendance_analysis.pdf
├── 03_data_visualizations.qmd
├── 03_data_visualizations.html
├── 03_data_visualizations.pdf
├── 04_business_report.qmd
├── 04_Report_Submission.pdf
├── 05_executive_presentation.qmd
├── 05_Slide_Deck_Submission.pptx
├── 06_export_visualizations.R
├── .gitignore
└── README.md
```

## Reproducibility

The analytical workflow was developed using R and Quarto.

Required software:

- R
- Quarto
- R packages: randomForest, knitr and rmarkdown

From the project root, run the data preparation script before rendering the analytical documents.

```bash
Rscript 01_data_cleaning.R

quarto render 02_attendance_analysis.qmd --to html

quarto render 03_data_visualizations.qmd --to html

Rscript 06_export_visualizations.R
```

The final executive PowerPoint presentation was redesigned separately from the original Quarto-generated presentation.

## Data License and Attribution

This project uses data from the [English Women's Football (EWF) Database](https://github.com/probjects/ewf-database), maintained by probjects.

The original dataset and materials derived from it are distributed under the [Creative Commons Attribution-ShareAlike 4.0 International License](https://creativecommons.org/licenses/by-sa/4.0/).

Modifications include data filtering, cleaning, feature engineering, statistical analysis, predictive modeling, and visualization.

All credit for the original database belongs to its respective contributors.

## About the Author

**Adélia Bristot**

- Master's student in Business Analytics at Tennessee Wesleyan University
- Bachelor's degree in Business Administration and Sport Management from Graceland University
- Former collegiate soccer player with international playing experience
- Interested in Sports Analytics, Predictive Modeling, Business Intelligence, and the commercial development of women's football

My professional interests lie at the intersection of data analytics, business strategy, and the sports industry.

---

> Historical attendance should serve as a starting point for growth, never as a ceiling on its potential.

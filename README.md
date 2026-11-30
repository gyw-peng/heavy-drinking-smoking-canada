# Heavy Drinking and Smoking in Canada

Do Canadian groups with a higher heavy drinking rate also have a higher smoking rate? I analysed 89 province, year, and age groups from Statistics Canada survey data. The project covers data checks and summaries in PostgreSQL, and correlation analysis and plots in R, with a written report.

## Findings

- 89 groups were compared. Each group is a province, a year (2019 to 2021), and an age group (18 to 34, 35 to 49, or 50 to 64).
- Across all groups, the correlation between heavy drinking and smoking is r = 0.28 (95% CI 0.07 to 0.46). That is a weak positive link with a wide interval.
- The link is strongest for ages 18 to 34 (r = 0.64) and weaker for ages 35 to 49 (r = 0.37) and 50 to 64 (r = 0.24).
- These are group averages. The analysis describes patterns across groups and does not show cause and effect.

![Scatter plot of smoking vs heavy drinking prevalence](figures/figure2_scatter_association.png)

The full write-up is in `report/Heavy_Drinking_Smoking_Report.pdf`.

## Data

Statistics Canada, Table 13-10-0096-01, *Health characteristics, annual estimates*:
https://www150.statcan.gc.ca/t1/tbl1/en/tv.action?pid=1310009601

`data/CLEAN_TABLES.csv` is the analysis dataset, filtered from that table to smoking and heavy drinking prevalence for the 10 provinces, three age groups (18 to 34, 35 to 49, 50 to 64), and 2019 to 2021. It has 89 rows, one per province, year, and age group, using the published point estimates. There is no row for Prince Edward Island in 2020, ages 35 to 49.

The full export is over 300,000 rows, so it is not included here. You can download it from the link above.

### How the data was prepared (in Excel)

1. Downloaded the full table (300,000+ rows).
2. Filtered to the 10 provinces, both sexes, ages 18 to 34, 35 to 49 and 50 to 64, and 2019 to 2021.
3. Kept the two indicators (smoking and heavy drinking) as percentages.
4. Removed unneeded columns, keeping the point estimates.
5. Reshaped to one row per province, year, and age group, with both rates as columns.
6. Checked for gaps (one row missing: Prince Edward Island, 2020, ages 35 to 49) and saved the result as `data/CLEAN_TABLES.csv`.

## Files

- `data/CLEAN_TABLES.csv`: the cleaned data
- `data/Data_Project_Tables_2025_Gavin_Peng.xlsx`: Excel pivot tables and charts
- `sql/Postgres_Query.sql`: data checks and summary tables
- `analysis/scatter_plot.R`: correlations and scatter plots
- `figures/`: plots made by the R script
- `report/Heavy_Drinking_Smoking_Report.pdf`: written report

## How to run it

1. Load `data/CLEAN_TABLES.csv` into PostgreSQL as a table called `clean_tables`, then run `sql/Postgres_Query.sql`.
2. In R, set the working directory to the project folder and run `analysis/scatter_plot.R`. It prints the correlations and saves the figures to `figures/`.

## Limitations

- The data is group averages, so the results describe groups, not individuals.
- People report their own habits, so some answers may be biased.
- The analysis does not control for income, education, or provincial policy.
- The 2020 and 2021 numbers may be affected by COVID-19.

## Possible extensions

- Weight groups by population size.
- Incorporate confidence intervals to reflect the uncertainty in each estimate.
- Fit a regression that controls for province and age group.

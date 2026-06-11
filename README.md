# Women in Decision Making and Household Expenditure Patterns

Applied economics portfolio project based on the thesis **Women in Decision Making and Household Expenditure Patterns** and the PSLM-HIES 2024-25 household survey workflow.

## Project Overview

This project studies whether women's decision-making power inside Pakistani households is associated with different household expenditure priorities. The thesis moves beyond the unitary household model and uses collective household and intra-household bargaining frameworks to test whether empowerment shifts spending away from subsistence or non-essential categories and toward welfare-enhancing categories such as education and health.

The uploaded final dataset contains **184,570 observations**, **30,124 unique household identifiers**, and **502 variables**. The Stata workflow constructs decision-making indicators, a Women's Empowerment Score, household composition controls, expenditure aggregates, budget shares, and adult-equivalent expenditure measures.

## Research Question

Do household consumption patterns differ when women have greater decision-making authority, after accounting for income, household structure, education, employment, region, and demographic characteristics?

## Methodology

The empirical strategy uses augmented Engel curve specifications. Budget shares are modeled as functions of log income or expenditure, women's empowerment, female education, household-head characteristics, employment, household size, dependency ratio, region, and age at first marriage.

$$
w_{kh} = \alpha_k + \beta_k \ln(Y_h) + \gamma_k WE_h + \delta_k X_h + \varepsilon_{kh}
$$

## Main Findings From The Thesis

The thesis reports that women's empowerment is statistically associated with lower food, clothing, and tobacco shares, and higher education and health shares. Income effects follow Engel's Law: as income rises, the food share falls while education and recreation shares rise. Female-headed households are reported to spend more on education and less on tobacco.

These findings support the collective household model: consumption outcomes vary with who has bargaining power inside the household, not only with total household resources.

## Women's Empowerment Score

The Women's Empowerment Score is a composite index from seven binary decision-making domains:

$$
WES_i = \sum_{j=1}^7 D_{ij}
$$

Each $D_{ij}=1$ when the woman decides herself or is consulted/jointly involved, and $D_{ij}=0$ when decisions are made by the husband, father/head, male members, or other non-consultative combinations. The score ranges from 0 to 7.

| Score | Category |
|---:|---|
| 0 | Least empowered |
| 1-4 | Moderately empowered |
| 5-6 | Highly empowered |
| 7 | Most empowered |

## Repository Structure

```text
data/
  raw/                       # Place merging all data.dta here; not tracked by Git
  processed/                 # Data profile and generated processed outputs
scripts/
  analysis.py                # Python reproduction workflow
  stata_to_python_workflow.py# Documented translation of Stata do-file steps
stata/
  original_workflow.do       # Uploaded Stata do-file
results/
  figures/                   # Generated portfolio charts
  tables/                    # Descriptive and regression tables
reports/
  thesis.pdf                 # Uploaded thesis PDF
docs/
  METHODOLOGY.md             # Theory, empirical strategy, equations
  MODELS.md                  # Regression model inventory
  CODEBOOK.md                # Variable codebook and transformations
  LINKEDIN_PROJECT_SUMMARY.md# LinkedIn-ready description
  DATA_NOTE.md               # Reproducibility and data-size notes
```

## Key Visuals

![Women's empowerment distribution](results/figures/empowerment_distribution.png)

![Empowerment and consumption shares](results/figures/empowerment_consumption_shifts.png)

## How To Reproduce

```bash
pip install -r requirements.txt
python scripts/analysis.py
```

Place the source file at `data/raw/merging all data.dta` before running the script.

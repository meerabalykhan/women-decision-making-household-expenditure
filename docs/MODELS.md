# Regression Model Inventory

The uploaded Stata do-file does not contain regression commands. The regression specifications below are extracted from the thesis methodology and results table.

## General Augmented Engel Curve

$$
w_{kh} = \alpha_k + \beta_k \ln(Y_h) + \gamma_k WE_h + \delta_1 FemEdu_h + \delta_2 HeadGender_h + \delta_3 HeadEdu_h + \delta_4 HeadEmp_h + \delta_5 FemWork_h + \delta_6 HHSize_h + \delta_7 DepRatio_h + \delta_8 Urban_h + \delta_9 AFM_h + \varepsilon_{kh}
$$

## Outcome Models

The thesis estimates separate models for food, health, education, clothing and footwear, recreation, and tobacco expenditure shares. See `results/tables/thesis_regression_table.md` for the thesis-reported coefficients.

## Reproducibility Note

The final `.dta` contains the derived variables, but the uploaded do-file ends before regression execution and does not show exact final Stata estimation commands or sample filters. The Python script therefore implements a transparent regression-ready pipeline and flags sample-size differences rather than silently forcing results to match the thesis table.

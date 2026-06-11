
"""Documented Python translation of the uploaded Stata do-file."""
import numpy as np
import pandas as pd


def decision_indicator(series, empowered_codes, not_empowered_codes):
    out = pd.Series(np.nan, index=series.index)
    out[series.isin(empowered_codes)] = 1
    out[series.isin(not_empowered_codes)] = 0
    return out


def add_empowerment_variables(df):
    df = df.copy()
    df["decision_edu"] = decision_indicator(df["s4eq01"], [1, 4, 5, 9], [2, 3, 6, 7, 8])
    df["decision_emp"] = decision_indicator(df["s4eq02"], [1, 4, 5, 9], [2, 3, 6, 7, 8])
    df["decision_marriage"] = decision_indicator(df["s4eq04"], [1, 4, 5], [2, 3, 6, 7])
    df["decision_food"] = decision_indicator(df["s4eq071"], [1, 4, 5], [2, 3, 6, 7])
    df["decision_clothing"] = decision_indicator(df["s4eq072"], [1, 4, 5], [2, 3, 6, 7])
    df["decision_medical"] = decision_indicator(df["s4eq073"], [1, 4, 5], [2, 3, 6, 7])
    df["decision_recreation"] = decision_indicator(df["s4eq074"], [1, 4, 5], [2, 3, 6, 7])
    decision_cols = [
        "decision_edu", "decision_emp", "decision_marriage", "decision_food",
        "decision_clothing", "decision_medical", "decision_recreation",
    ]
    df["empowerment_score"] = df[decision_cols].sum(axis=1, min_count=1)
    df["empowerment_cat"] = np.select(
        [df["empowerment_score"].eq(0), df["empowerment_score"].between(1, 4), df["empowerment_score"].between(5, 6), df["empowerment_score"].eq(7)],
        [1, 2, 3, 4],
        default=np.nan,
    )
    return df


def add_household_controls(df):
    df = df.copy()
    df["dependent"] = df["child_under15"] + df["elder_above64"]
    df["dep_ratio"] = df["working_age_member"] / df["dependent"].replace(0, np.nan)
    df["adults"] = df["working_age_member"] + df["elder_above64"]
    df["AE"] = 0.3 + 0.7 * df["adults"] + 0.5 * df["child_under15"]
    df["AETE"] = df["total_expd"] / df["AE"].replace(0, np.nan)
    return df


def add_budget_shares(df):
    df = df.copy()
    df["foodshare_AE"] = df["totalfood_exp"] / df["AETE"].replace(0, np.nan)
    df["education1_totalshare"] = df["education_exp"] / df["total_expd"].replace(0, np.nan)
    df["health1_totalshare"] = df["health_exp"] / df["total_expd"].replace(0, np.nan)
    df["clothingfootwear1_totalshare"] = df["clothingfootwear_exp"] / df["total_expd"].replace(0, np.nan)
    df["tobacco1_totalshare"] = df["tobacco_exp_annual"] / df["total_expd"].replace(0, np.nan)
    df["recreation1_totalshare"] = df["recreation_exp"] / df["total_expd"].replace(0, np.nan)
    return df

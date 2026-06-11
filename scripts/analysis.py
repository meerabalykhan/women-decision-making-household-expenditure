
"""Reproduce project tables from the PSLM-HIES Stata dataset.

Place `merging all data.dta` in `data/raw/` before running this script.
"""
from pathlib import Path
import json

import pandas as pd

PROJECT = Path(__file__).resolve().parents[1]
DATA = PROJECT / "data" / "raw" / "merging all data.dta"
OUT_TABLES = PROJECT / "results" / "tables"

EMP_LABELS = {1: "Least empowered", 2: "Moderately empowered", 3: "Highly empowered", 4: "Most empowered"}
EDU_LABELS = {1: "No education", 2: "Primary", 3: "Middle", 4: "Lower secondary", 5: "Higher secondary", 6: "Undergraduate", 7: "Postgraduate"}


def main():
    if not DATA.exists():
        raise FileNotFoundError(f"Missing {DATA}. Add the .dta file before running analysis.")
    OUT_TABLES.mkdir(parents=True, exist_ok=True)
    cols = [
        "hhcode", "empowerment_score", "empowerment_cat", "edu_cat", "head_gender",
        "foodshare_AE", "education1_totalshare", "health1_totalshare",
        "clothingfootwear1_totalshare", "tobacco1_totalshare", "recreation1_totalshare",
        "breadshare_AE", "eatoutshare_AE", "produceshare_AE", "poultryshare_AE",
        "dairyshare_AE", "sweetshare_AE", "oilshare_Ae", "miscshare_AE", "decision_edu",
    ]
    df = pd.read_stata(DATA, columns=cols, convert_categoricals=False)
    df["empowerment_label"] = df["empowerment_cat"].map(EMP_LABELS)
    df["edu_label"] = df["edu_cat"].map(EDU_LABELS)
    profile = {
        "observations": int(len(df)),
        "unique_households": int(df["hhcode"].nunique()),
        "empowerment_counts": df["empowerment_label"].value_counts().to_dict(),
    }
    (PROJECT / "data" / "processed" / "data_profile.json").write_text(json.dumps(profile, indent=2), encoding="utf-8")
    df["empowerment_label"].value_counts().reindex(list(EMP_LABELS.values())).to_csv(OUT_TABLES / "empowerment_distribution.csv")
    df["edu_label"].dropna().value_counts().to_csv(OUT_TABLES / "female_education_distribution.csv")
    consumption = {
        "Breads & cereals": "breadshare_AE", "Eat out": "eatoutshare_AE", "Produce": "produceshare_AE",
        "Poultry": "poultryshare_AE", "Dairy": "dairyshare_AE", "Sweets": "sweetshare_AE",
        "Oils": "oilshare_Ae", "Misc. food": "miscshare_AE", "Education": "education1_totalshare",
        "Tobacco": "tobacco1_totalshare",
    }
    cons = df.groupby("empowerment_label")[[*consumption.values()]].mean().rename(columns={v: k for k, v in consumption.items()}) * 100
    cons.reindex(list(EMP_LABELS.values())).round(2).to_csv(OUT_TABLES / "consumption_by_empowerment.csv")
    print("Analysis tables written to", OUT_TABLES)


if __name__ == "__main__":
    main()

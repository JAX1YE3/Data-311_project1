import numpy as np
import pandas as pd

#reproducible random seed 
rng = np.random.default_rng(42)

#number of rows = 100
n_rows = 100
buildings = ["Building A", "Building B", "Building C", "Landfill A", "Landfill B", "Landfill C"]
audit_types = ["Landfill Audit", "Building Audit"]

#16 weeks in a semester
weeks = [f"Week {i}" for i in range(1, 17)]

#synthetic generation of data
compost_wt = np.round(rng.uniform(10.0,65.0,size=n_rows),2) #input weights are comparable to the real data given
landfill_wt = np.round(rng.uniform(15.0,80.0,size=n_rows),2)
recycling_wt = np.round(rng.uniform(5.0,45.0,size=n_rows),2)
other_wt = np.round(rng.choice([0.0,0.2,0.5,0.7,1.0,1.2], size=n_rows),2)
raw_pct = rng.dirichlet(alpha=[2, 5, 3, 1], size=n_rows)
compost_vol_pct = np.round(raw_pct[:,0],2)
landfill_vol_pct = np.round(raw_pct[:,1],2)
other_vol_pct = np.round(raw_pct[:,3],2)
recycling_vol_pct = np.round(1.0 - (compost_vol_pct + landfill_vol_pct + other_vol_pct),2)

#dictionary for synthetic data generation
synthetic_dict = {
    "audit_id": [f"S_AUD_{i:03d}" for i in range(1, n_rows + 1)],
    "record_type": rng.choice(audit_types, size=n_rows),
    "building": rng.choice(buildings, size=n_rows),
    "Date": pd.date_range(start="2026-01-01", periods=n_rows, freq="D"),
    "compost_wt": compost_wt,
    "landfill_wt_lbs": landfill_wt,
    "recycling_wt_lbs": recycling_wt,
    "other_wt_lbs": other_wt,
    "total_wt_lbs": compost_wt + landfill_wt + recycling_wt + other_wt,
    "compost_vol_pct": compost_vol_pct,
    "landfill_vol_pct": landfill_vol_pct,
    "recycling_vol_pct": recycling_vol_pct,
    "other_vol_pct": other_vol_pct,
    "compost_wt_pct": np.round(compost_wt / (compost_wt + landfill_wt + recycling_wt + other_wt), 2),
    "landfill_wt_pct": np.round(landfill_wt / (compost_wt + landfill_wt + recycling_wt + other_wt), 2),
    "recycling_wt_pct": np.round(recycling_wt / (compost_wt + landfill_wt + recycling_wt + other_wt), 2),
    "other_wt_pct": np.round(other_wt / (compost_wt + landfill_wt + recycling_wt + other_wt), 2),
    "diversion_rate": np.round((compost_wt + recycling_wt) / (compost_wt + landfill_wt + recycling_wt + other_wt), 2),
    "comments": rng.choice(["Compostable coffee cups found in recycling.", "Needs improvement.", "Unmarked bin in building.", "Keep clean."], size=n_rows)
}

#synthetic data frame creation
synthetic_df = pd.DataFrame(synthetic_dict)
synthetic_df.to_csv("synthetic_audit_data.csv", index=False)
"""Check the unfiltered Power BI results against the original patient file."""
from pathlib import Path
import pandas as pd

patients = pd.read_csv(Path(__file__).with_name("Smoking_Health_Analysis.csv"))
assert patients.Patient_ID.is_unique and patients.Patient_ID.notna().all()
assert patients.Smoking_Status.isin(["Current Smoker", "Former Smoker", "Never Smoked"]).all()
patients["current"] = patients.Smoking_Status.eq("Current Smoker")
smokers = patients.loc[patients.current]
print("Patients", len(patients), "Current smokers", len(smokers))
print(smokers[["Cigarettes_Per_Day", "Years_Smoking"]].mean().round(2))
for field in ["Region", "Diagnosed_Organ", "Gender"]:
    groups = patients.groupby(field).current.agg(["sum", "size"])
    groups.columns = ["Current", "Patients"]
    groups["Percent"] = (100 * groups.Current / groups.Patients).round(2)
    assert groups.Current.sum() == len(smokers)
    assert groups.Patients.sum() == len(patients)
    print(groups)

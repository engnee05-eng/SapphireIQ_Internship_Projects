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
patients["Age band"] = pd.cut(patients.Age, [17, 29, 39, 49, 59, 69, 85], labels=["18-29", "30-39", "40-49", "50-59", "60-69", "70-85"])
for field in ["Region", "Diagnosed_Organ", "Gender", "Age band"]:
    groups = patients.groupby(field, observed=True).current.agg(["sum", "size"])
    groups.columns = ["Current", "Patients"]
    groups["Percent"] = (100 * groups.Current / groups.Patients).round(2)
    assert groups.Current.sum() == len(smokers)
    assert groups.Patients.sum() == len(patients)
    print(groups)

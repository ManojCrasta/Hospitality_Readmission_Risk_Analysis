# Data
 
## Dataset: Diabetes 130-US Hospitals (1999–2008)
 
This dataset covers 10 years (1999–2008) of clinical care at 130 US hospitals and integrated delivery networks. Each row is one hospital encounter for a patient diagnosed with diabetes. The goal is to predict **early readmission**, meaning the patient returned to hospital within 30 days of discharge.
 
| | |
|---|---|
| **Rows** | 101,766 encounters |
| **Columns** | 50 (patient demographics, admission details, lab tests, diagnoses, diabetes medications, readmission outcome) |
| **Target column** | `readmitted` — `<30`, `>30` or `NO` |
| **Source** | UCI Machine Learning Repository (donated 5 Feb 2014) |
 
### Files
 
| File | Description |
|---|---|
| `diabetic_data.csv` | Main dataset, one row per encounter (18.3 MB) |
| `IDS_mapping.csv` | Lookup descriptions for `admission_type_id`, `discharge_disposition_id` and `admission_source_id` |
 

## Owners / Creators
 
- **John Clore**
- **Krzysztof Cios**
- **Jonathan DeShazo**
- **Beata Strack**
## Links
 
- Dataset page: [UCI Machine Learning Repository – Diabetes 130-US Hospitals](https://archive.ics.uci.edu/dataset/296/diabetes+130-us+hospitals+for+years+1999-2008)
- DOI: [https://doi.org/10.24432/C5230J](https://doi.org/10.24432/C5230J)
- Original paper: [Impact of HbA1c Measurement on Hospital Readmission Rates (Strack et al., 2014)](https://www.hindawi.com/journals/bmri/2014/781670/)
## Citation
 
> Clore, J., Cios, K., DeShazo, J., & Strack, B. (2014). *Diabetes 130-US Hospitals for Years 1999-2008* [Dataset]. UCI Machine Learning Repository. https://doi.org/10.24432/C5230J
 

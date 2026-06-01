# 🎓 University Admission Trend Analysis

A complete data analytics project performing end-to-end preprocessing, exploratory analysis, and enrollment trend prediction on a **university student and teacher database** from UBIT, University of Karachi.

---

## 📌 Project Summary

This project demonstrates a full data pipeline — from raw relational database exports to a cleaned, analysis-ready dataset loaded into **Power BI** for interactive dashboards.

| Detail | Info |
|---|---|
| **Domain** | Education / University Analytics |
| **Tools Used** | Python, Pandas, NumPy, Matplotlib, Seaborn, Scikit-learn, SQL Server, Power BI |
| **Dataset Source** | UBIT, University of Karachi — Student & Teacher Database |
| **Output** | `Cleaned_Merged.csv` → Power BI Dashboard |

---

## 📁 Project Structure

```
University_Admission_Trend_Analysis/
│
├── University_Admission_Trend_Analysis.ipynb   ← Main Python notebook (full pipeline)
│
├── students_teacher_database_schema/           ← Raw database files
│   ├── MergedDB.csv                            ← Student records (GPA, Major, Dept, Attendance)
│   ├── 321.sql                                 ← SQL schema (auxiliary tables)
│   ├── 9876.sql                                ← SQL schema (full university schema)
│   ├── Group 12.sql                            ← Merge queries (multi-table JOIN)
│   ├── Database Schema.pdf                     ← Entity-Relationship diagram
│   ├── Queries.docx                            ← SQL queries documentation
│   └── ...                                     ← Other DB exports (.bacpac, .bak, .dacpac)
│
├── Final_output/
│   ├── Cleaned_Merged.csv                      ← Final cleaned dataset (Power BI input)
│   ├── Merged.csv                              ← Raw merged admission data
│   └── Final_Merged.pbix                       ← Power BI dashboard file
│
└── Report/
    └── addimision trend.pdf                    ← Final project report
```

---

## 🔄 Pipeline Walkthrough

### Step 1 — Load Raw Data
Two main CSV sources are loaded:
- `MergedDB.csv` — student records with GPA, major, department, attendance
- `Merged.csv` — admission records with seat number, name, department, class year

### Step 2 — Merge Datasets
Both datasets are concatenated into a single unified dataframe after aligning column names to a common schema.

### Step 3 — Data Cleaning
- Remove duplicate rows
- Drop columns with more than 60% missing values
- Fill nulls: `median` for numeric, `"Unknown"` for categorical
- Standardize text (strip whitespace, title case)
- Validate GPA within 0.0–4.0 range

### Step 4 — Schema Alignment & Export
Cleaned dataframe is exported as `Final_output/Cleaned_Merged.csv`, matching the schema used in the Power BI dashboard.

### Step 5 — Exploratory Data Analysis (EDA)
Charts generated and saved to `Final_output/`:

| Chart | Insight |
|---|---|
| Enrollment by Year | Admission trend over time |
| Students by Department | Top departments |
| Students by Major | Most popular majors |
| GPA Distribution | Academic performance spread |
| Attendance Distribution | Attendance patterns |
| GPA vs Attendance | Correlation analysis |

### Step 6 — Trend Prediction (Scikit-learn)
Linear Regression model trained on historical yearly enrollment data to forecast admissions for the next 3 years.

---

## 📊 Power BI Dashboard

The `Final_Merged.pbix` file contains an interactive dashboard built from `Cleaned_Merged.csv`, including:
- Enrollment trend over years
- Department-wise student distribution
- GPA and attendance analytics

> Open `Final_output/Final_Merged.pbix` in **Power BI Desktop** to explore the dashboard.

---

## ▶️ How to Run

**1. Clone the repository**
```bash
git clone https://github.com/iabbaszaidi/University_Admission_Trend_Analysis.git
cd University_Admission_Trend_Analysis
```

**2. Install dependencies**
```bash
pip install pandas numpy matplotlib seaborn scikit-learn
```

**3. Open the notebook**
```bash
jupyter notebook University_Admission_Trend_Analysis.ipynb
```

**4. Run all cells** — the notebook will load data, clean it, generate charts, and export `Cleaned_Merged.csv`.

---

## 🛠 Tech Stack

| Tool | Purpose |
|---|---|
| **Python** | Core data processing |
| **Pandas / NumPy** | Data manipulation |
| **Matplotlib / Seaborn** | Visualizations |
| **Scikit-learn** | Linear Regression for trend prediction |
| **SQL Server** | Source relational database |
| **Power BI** | Interactive dashboard |

---

## 👤 Author

**Mohammad Abbas**  
BSc Software Engineering — UBIT, University of Karachi (2025)  
Data Analytics Intern @ Meezan Bank Limited

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Mohammad%20Abbas-blue?logo=linkedin)](https://linkedin.com/in/mohammad-abbas-a23951248)
[![GitHub](https://img.shields.io/badge/GitHub-iabbaszaidi-black?logo=github)](https://github.com/iabbaszaidi)

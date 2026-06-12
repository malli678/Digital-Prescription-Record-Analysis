# Digital Prescription Record Analysis

## Project Overview

The Digital Prescription Record Analysis project is a Healthcare Informatics solution designed to digitize prescription management, improve record accuracy, and provide analytical insights into prescription trends.

The project implements a complete ETL (Extract, Transform, Load) pipeline using Python, Pandas, MySQL, SQL Analytics, and Data Visualization.

The system processes raw prescription datasets, applies business validation rules, stores clean records in MySQL, and generates analytical dashboards for healthcare decision-making.

---

## Objective

- Digitize prescription management
- Improve patient safety through data validation
- Eliminate duplicate and invalid records
- Store clean healthcare records in MySQL
- Analyze prescription trends
- Generate business insights through dashboards

---

## Technologies Used

| Technology | Purpose |
|------------|----------|
| Python | ETL Development |
| Pandas | Data Cleaning & Transformation |
| NumPy | Data Processing |
| MySQL | Data Storage |
| SQLAlchemy | Python-MySQL Connection |
| PyMySQL | Database Connectivity |
| Matplotlib | Visualization |
| Seaborn | Dashboard Styling |
| Jupyter Notebook | Development Environment |

---

## Dataset Information

The project contains four datasets with 1000 records each.

### Patients Dataset

| Column |
|----------|
| patient_id |
| patient_name |
| gender |
| age |
| contact_no |

### Doctors Dataset

| Column |
|----------|
| doctor_id |
| doctor_name |
| specialization |
| hospital_name |

### Medicines Dataset

| Column |
|----------|
| medicine_id |
| medicine_name |
| category |

### Prescriptions Dataset

| Column |
|----------|
| prescription_id |
| patient_id |
| doctor_id |
| medicine_id |
| dosage |
| frequency |
| prescribed_date |

---

## Project Architecture

```text
CSV Files
    ↓
Python ETL Pipeline
    ↓
Data Cleaning & Validation
    ↓
Business Rules
    ↓
MySQL Database
    ↓
SQL Analytics
    ↓
Matplotlib & Seaborn Dashboards
```

---

## Business Rules Implemented

### Patient Rules

- Age must be between 0 and 100
- Unknown Gender → U
- Missing contact numbers handled

### Prescription Rules

- Duplicate prescriptions removed
- Invalid patient IDs rejected
- Invalid doctor IDs rejected
- Invalid medicine IDs rejected
- Missing dosage → Not Provided
- Missing frequency → Not Provided

---

## ETL Process

### Step 1: Import Libraries

```python
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns

from sqlalchemy import create_engine
```

### Step 2: Load CSV Files

```python
patients = pd.read_csv('../datasets/patients_1000.csv')
doctors = pd.read_csv('../datasets/doctors_1000.csv')
medicines = pd.read_csv('../datasets/medicines_1000.csv')
prescriptions = pd.read_csv('../datasets/prescriptions_1000.csv')
```

### Step 3: Data Cleaning

- Missing Value Handling
- Gender Standardization
- Age Validation
- Contact Number Processing
- Dosage Standardization
- Frequency Standardization
- Duplicate Removal

### Step 4: Data Validation

- Patient Validation
- Doctor Validation
- Medicine Validation

### Step 5: Database Loading

```python
engine = create_engine(
    "mysql+pymysql://root:root@localhost/digital_prescription_db"
)
```

Clean data loaded into MySQL tables:

- patients
- doctors
- medicines
- prescriptions

---

## SQL Analytics

### Most Frequently Prescribed Medicines

Identifies medicines with the highest prescription count.

### Doctor-wise Prescription Volume

Compares prescription counts across doctors.

### Gender-wise Prescription Distribution

Analyzes prescriptions based on patient gender.

### Age Group Analysis

Categorizes patients into age groups and compares prescription volume.

### High Prescribing Doctors

Detects doctors issuing unusually high numbers of prescriptions.

### Daily Prescription Trend

Analyzes prescription activity over time.

---

## Dashboards

### 1. Top Prescribed Medicines

![Top Medicines](dashboards/top_medicines.png)

---

### 2. Doctor-wise Prescription Volume

![Doctor Volume](dashboards/doctor_volume.png)

---

### 3. Gender-wise Prescription Distribution

![Gender Distribution](dashboards/gender_distribution_analysis.png)

---

### 4. Age Group Analysis

![Age Group Analysis](dashboards/age_group_analysis.png)

---

### 5. High Prescribing Doctors

![High Prescribing Doctors](dashboards/high_prescribing_doctors.png)

---

### 6. Daily Prescription Trend

![Daily Trend](dashboards/daily_trend.png)

---

## Project Structure

```text
Digital-Prescription-Record-Analysis
│
├── datasets
│   ├── patients_1000.csv
│   ├── doctors_1000.csv
│   ├── medicines_1000.csv
│   └── prescriptions_1000.csv
│
├── notebooks
│   └── Digital_Prescription_Record_Analysis.ipynb
│
├── sql
│   ├── create_database.sql
│   └── analytics_queries.sql
│
├── dashboards
│   ├── top_medicines.png
│   ├── doctor_volume.png
│   ├── gender_distribution_analysis.png
│   ├── age_group_analysis.png
│   ├── high_prescribing_doctors.png
│   └── daily_trend.png
│
├── README.md
│
└── requirements.txt
```

---

## Key Findings

- Prescription records were successfully cleaned and validated.
- Missing values were handled according to business requirements.
- Duplicate prescriptions were eliminated.
- Prescription trends were analyzed using SQL and Python.
- Dashboard visualizations provide quick healthcare insights.
- The ETL pipeline improved overall data quality and usability.

---

## Outcome

A robust Python-based ETL solution that automates healthcare data ingestion, cleaning, validation, MySQL storage, SQL analytics, and dashboard generation.

---

## Future Enhancements

- Streamlit Dashboard
- Real-time Prescription Monitoring
- Automated Alert System
- Doctor Performance Analytics
- Predictive Healthcare Analytics

---

## Author

Malli

GitHub: https://github.com/malli678

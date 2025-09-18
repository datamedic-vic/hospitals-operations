<h1>🏥 Healthcare Analytics with SQL</h1>

## 📌 Project Overview
This project explores healthcare data stored in the `healthcare_staging` table using SQL-based Exploratory Data Analysis (EDA).

The dataset includes patient demographics, admissions, diagnoses, billing, insurance providers, prescribed medications, doctors, and hospitals.

The goal of this project is to uncover patterns in patient care, hospital utilization, insurance coverage, and treatment costs. Findings are presented in a **Problem → Solution → Impact** format to make insights actionable for healthcare stakeholders.

---

## 🗂️ Dataset Columns
- **Name** – Patient name  
- **Medical Condition** – Diagnosis of the patient  
- **Blood Type** – Patient’s blood group  
- **Gender** – Patient gender  
- **Date of Admission** – Hospital admission date  
- **Doctor** – Attending physician  
- **Hospital** – Hospital of admission  
- **Insurance Provider** – Insurance company covering the patient  
- **Billing Amount** – Cost of admission  
- **Room Number** – Assigned hospital room  
- **Admission Type** – Elective, Emergency, etc.  
- **Discharge Date** – Date of discharge  
- **Medication** – Prescribed drugs  
- **Test Result** – Diagnostic outcomes  

---

## 🔍 Key SQL Queries
- 📊 Most common medical condition  
- 🩸 Blood type distribution  
- ⏱️ Average length of stay  
- 💊 Most prescribed medication  
- 🏦 Preferred insurance provider  
- 💵 Average billing per condition  
- 🏥 Admission type breakdown  
- 👨‍⚕️ Top performing doctors  
- 🏨 Most visited hospital  

➡️ All queries are included in the **exploratory_data_analysis.sql** file.

---

## 📊 Findings (Problem → Solution → Impact)
- **Most common condition**: Arthritis → Hospitals should expand orthopedic and rheumatology services.  
- **Most common blood type**: O+ → Blood banks must prioritize stocking O+.  
- **Average length of stay**: 15 days → Strengthen discharge planning and outpatient services.  
- **Most prescribed medication**: Lipitor → Ensure reliable supply chain management.  
- **Top insurance provider**: Cigna → Build strategic partnerships and streamline claims.  
- **Highest billing condition**: Obesity ($25,845.36) → Invest in preventive health programs.  
- **Admission type**: Elective most prevalent → Optimize resources for elective procedures.  
- **Top doctor**: Dr. John Smith (12 patients) → Recognize contributions while balancing workloads.  
- **Most visited hospital**: Ltd Smith → Allocate resources and staff to manage high demand.  

---

## 🛠️ Tools & Technologies
- 🗄️ SQL (MySQL/PostgreSQL compatible) – for data exploration and querying  
- 📈 (Optional) Python / Pandas / Tableau / Power BI – for extended visualization and reporting  

---

## 📌 How to Use
- Clone the repository:  
  ```bash
  git clone https://github.com/datamedic-vic/hospitals-operations.git
  cd hospitals-operations
- Load the dataset into your SQL database.
- Run the queries in your SQL workbench.
- Review insights in the report.

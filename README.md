# Predictive Maintenance & Machine Failure Analysis

An end-to-end data analytics project exploring machine failure patterns and operating-condition risks using the **UCI AI4I 2020 Predictive Maintenance Dataset**.

The project combines **SQL, Python, and Power BI** to examine machine performance, investigate failure indicators, and identify operating conditions associated with higher failure rates.

## Project Overview

Unplanned machine failures can disrupt manufacturing operations, increase maintenance costs, and affect production efficiency. Understanding patterns associated with equipment failures can help support better maintenance planning and operational decisions.

This project explores a synthetic predictive maintenance dataset containing 10,000 machine records. It combines SQL-based analysis, Python exploratory data analysis, and interactive Power BI dashboards to investigate machine failures and their relationship with operating conditions.

**Important:** The AI4I 2020 dataset is synthetic. This project is an exploratory analysis and does not use real factory data or develop a machine-learning prediction model.

## Objectives

- Examine the dataset structure, data quality, and machine characteristics.
- Analyse overall machine failure rates and failure-mode distributions.
- Investigate relationships between operating conditions and machine failures.
- Identify combinations of operating conditions associated with higher failure rates.
- Use Python to explore differences between normal and failed machines.
- Develop interactive dashboards to communicate findings.
- Derive meaningful observations that could support further investigation into maintenance strategies.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL Workbench | Data validation, querying, and SQL analysis |
| Python | Exploratory data analysis |
| Pandas & NumPy | Data manipulation and numerical analysis |
| Matplotlib & Seaborn | Data visualization |
| Power BI | Interactive dashboard development |
| DAX | Measures and calculated columns |

## Dataset

**Source:** [UCI Machine Learning Repository – AI4I 2020 Predictive Maintenance Dataset](https://archive.ics.uci.edu/dataset/601/ai4i+2020+predictive+maintenance+dataset)

The dataset contains 10,000 records and 14 original columns describing machine operating conditions, machine types, and failure indicators.

Key variables include:

- Air temperature
- Process temperature
- Rotational speed
- Torque
- Tool wear
- Machine failure
- Failure-mode indicators: TWF, HDF, PWF, OSF, and RNF

## Project Workflow

### 1. SQL Analysis – MySQL Workbench

MySQL was used for data validation, exploratory querying, and structured analysis.

**Key activities:**
- Dataset inspection and data-quality checks.
- Validation of unique identifiers, missing values, and data ranges.
- Analysis of machine failure rates by machine type.
- Failure-mode frequency analysis.
- Grouping operating conditions into meaningful ranges.
- Analysis of torque, tool wear, rotational speed, and temperature differences.
- Combined analysis of torque and tool wear.

**Key findings from SQL:**

- The overall machine failure rate was **3.39%**, with 339 failures among 10,000 records.
- Type L machines recorded the highest failure rate at **3.92%**, followed by Type M at 2.77% and Type H at 2.09%.
- HDF (Heat Dissipation Failure) was the most frequently recorded failure-mode indicator, with 115 occurrences.
- Machines with torque of 60 Nm and above had a failure rate of **41.84%**.
- Machines with tool wear above 150 minutes had a failure rate of **6.06%**.
- The combination of torque of 60 Nm and above and tool wear above 150 minutes showed a **69.35% failure rate**, with 43 failures among 62 machines.

These findings helped identify operating-condition groups that warranted closer examination.

### 2. Python Exploratory Data Analysis

Python was used to investigate operating conditions, relationships between variables, and failure-mode patterns.

**Libraries:** Pandas, NumPy, Matplotlib, and Seaborn.

**Key activities:**
- Data inspection and preparation.
- Creation of a temperature-difference variable.
- Correlation analysis.
- Comparison of average operating conditions between normal and failed machines.
- Distribution analysis using boxplots.
- Examination of overlapping failure-mode indicators.
- Analysis of failure-mode combinations.

**Key findings from Python:**

- Failed machines showed higher average torque and tool wear than normal machines.
- Average torque was **50.17 Nm** for failed machines compared with 39.63 Nm for normal machines.
- Average tool wear was **143.78 minutes** for failed machines compared with 106.69 minutes for normal machines.
- Failed machines had a lower average rotational speed (1,496.49 rpm) than normal machines (1,540.26 rpm).
- Failure-mode indicators showed varying degrees of association with the machine-failure target.
- Approximately **90.27%** of failed machines had exactly one failure-mode indicator, while 7.08% had multiple indicators and 2.65% had none.

**Additional observation – RNF:**

The RNF indicator appeared 19 times across the complete dataset, but only once among the 339 machines labelled as failed. The remaining 18 occurrences were among machines labelled as normal. This is an important dataset characteristic to consider when interpreting the failure-mode indicators.

### 3. Power BI Dashboard

A two-page interactive dashboard was developed to present the analysis and make the findings easier to explore.

**Page 1 – Overview**

- Overall machine performance and failure summary.
- Failure rate by machine type.
- Failure-mode distribution.
- Air and process temperature comparison.
- Machine summary by type.

**Page 2 – Risk Analysis**

- Failure rates across tool-wear ranges.
- Failure rates across torque ranges.
- Failure rates across rotational-speed ranges.
- Failure rates across temperature-difference ranges.
- Combined torque and tool-wear analysis using a matrix.
- KPI cards highlighting selected operating-condition groups.

The dashboards include interactive machine-type filtering, allowing users to examine how failure patterns vary across machine types.

## Key Findings & Insights

### 1. Overall Machine Performance

| Metric | Result |
|---|---:|
| Total machines analysed | 10,000 |
| Failed machines | 339 |
| Normal machines | 9,661 |
| Overall failure rate | 3.39% |

The dataset contains a relatively small proportion of failed machines compared with normal machines.

### 2. Failure Rate by Machine Type

| Machine Type | Total Machines | Failed Machines | Failure Rate |
|---|---:|---:|---:|
| L | 6,000 | 235 | 3.92% |
| M | 2,997 | 83 | 2.77% |
| H | 1,003 | 21 | 2.09% |

Type L recorded the highest failure rate among the three machine types.

### 3. Failure-Mode Distribution

| Failure Mode | Count |
|---|---:|
| Heat Dissipation Failure (HDF) | 115 |
| Overstrain Failure (OSF) | 98 |
| Power Failure (PWF) | 95 |
| Tool Wear Failure (TWF) | 46 |
| Random Failure (RNF) | 19 |

Failure-mode indicators can overlap, so these counts should not be interpreted as mutually exclusive machine totals.

The Power BI failure-mode visual focuses on failed machines. Consequently, its RNF count is 1, whereas the overall dataset contains 19 RNF flags.

### 4. Operating-Condition Analysis

**Torque**

| Torque Range | Failure Rate |
|---|---:|
| Below 20 Nm | 14.91% |
| 20–40 Nm | 0.59% |
| 40–60 Nm | 3.67% |
| 60 Nm and above | 41.84% |

The highest torque band showed a notably higher failure rate, although it contained only 239 machines.

**Tool Wear**

| Tool Wear Range | Failure Rate |
|---|---:|
| 0–50 minutes | 2.17% |
| 51–100 minutes | 2.33% |
| 101–150 minutes | 2.18% |
| Above 150 minutes | 6.06% |

The above-150-minute group recorded the highest failure rate among the tool-wear bands.

**Rotational Speed**

The 1,200–1,499 rpm group recorded a 5.66% failure rate, compared with 0.55% for the 1,500–1,799 rpm group. These differences suggest that rotational speed may also be worth examining alongside other operating conditions.

**Temperature Difference**

The group with a temperature difference below 10 K recorded a 4.35% failure rate, compared with 2.29% for the 10–12 K group.

### 5. Combined Torque and Tool Wear Analysis

The group with torque of 60 Nm and above and tool wear above 150 minutes recorded a **69.35% failure rate**, with 43 failures among 62 machines.

This was the highest failure rate identified in the specific combined torque and tool-wear groupings examined.

Although this is a notable pattern, the group represents a relatively small portion of the dataset. It should be treated as an observation for further investigation rather than a universal failure threshold.

### 6. Overall Analytical Insights

Bringing the SQL, Python, and Power BI findings together highlights several observations:

- Higher torque and greater tool wear were associated with increased machine failure rates in the analysed dataset.
- The combination of high torque and tool wear above 150 minutes showed a particularly high observed failure rate.
- Machine type and rotational speed also showed differences in failure rates.
- Individual failure-mode indicators did not always align with the overall machine-failure label.
- Examining combinations of operating conditions provided additional insight beyond analysing individual variables separately.

## Recommendations & Further Investigation

Based on the observed patterns, the following areas could be considered for further investigation:

1. **Monitor high-torque operating conditions:** Investigate machines operating at higher torque levels to understand whether the observed association is consistent under different operating conditions.
2. **Examine tool-wear progression:** Further evaluate maintenance and inspection schedules for machines with greater tool wear.
3. **Consider combined operating conditions:** Investigate torque and tool-wear combinations together rather than relying on a single operating variable.
4. **Validate findings using real operational data:** Compare these observations against actual machine records before using them to inform maintenance decisions.

These are exploratory recommendations based on the dataset, not validated maintenance policies or engineering thresholds.

## Dashboard Preview

**[View or Download the Full Dashboard PDF](Predictive_Maintenance_Dashboard.pdf)**

### Overview

![Overview Dashboard](Images/overview_dashboard.png)

### Risk Analysis

![Risk Analysis Dashboard](Images/risk_analysis_dashboard.png)

## Repository Structure

```text
Predictive-Maintenance-Analysis/
│
├── Data/
│   └── ai4i2020.csv
│
├── SQL/
│   └── predictive_maintenance_queries.sql
│
├── Images/
│   ├── overview_dashboard.png
│   └── risk_analysis_dashboard.png
│
├── PowerBI/
│   └── Predictive_Maintenance_Analysis.pbix
│
├── Predictive_Maintenance_Analysis.ipynb
│
├── Predictive_Maintenance_Dashboard.pdf
│
└── README.md
```

## Methodology & Limitations

- The AI4I 2020 dataset is synthetic and does not represent actual factory operations or real-world machine measurements.
- The analysis identifies patterns and associations, not causal relationships.
- Correlation does not establish causation.
- Some operating-condition groups contain relatively few records and should be interpreted cautiously.
- Failure-mode indicators can overlap and do not necessarily correspond one-to-one with the overall machine-failure label.
- The project does not include machine-learning model development, failure prediction, or model deployment.
- The observed thresholds are dataset-specific analytical groupings, not universal engineering or maintenance limits.
- Findings should be validated using real operational data before being applied in an industrial environment.

## Conclusion

This project demonstrates an end-to-end data analytics workflow, combining SQL querying, Python exploratory analysis, and Power BI visualization to investigate machine failure patterns.

The analysis identified differences in failure rates across machine types and operating conditions, with particularly notable patterns involving higher torque and tool wear. Python analysis provided additional insight into operating-condition differences and overlapping failure-mode indicators, while the Power BI dashboards brought the findings together in an interactive format.

Although the synthetic dataset limits direct real-world application, the project demonstrates how data analytics can be used to explore equipment performance, identify patterns worth investigating, and support further work in predictive maintenance.

---

**Tools:** MySQL | Python | Pandas | NumPy | Matplotlib | Seaborn | Power BI | DAX

**Dataset:** UCI AI4I 2020 Predictive Maintenance Dataset

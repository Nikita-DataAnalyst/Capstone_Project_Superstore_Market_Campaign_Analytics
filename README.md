# Superstore Marketing Campaign Analysis

**Tools:** Python (Pandas, NumPy, SciPy, scikit-learn) · Excel · Power BI (DAX)

An end-to-end customer analytics project that studies who responded to a Gold Membership marketing campaign, segments customers by value and behaviour, and recommends who to target next.

---

## Business Problem

A retail business ran a Gold Membership campaign, and only a small share of customers accepted it. The goal of this project is to answer three questions:

1. Which customers are most likely to accept an offer like this?
2. How can customers be grouped into meaningful segments for targeting?
3. Who should receive a follow-up offer to improve the next campaign's conversion?

## Dataset

- **Size:** 2,240 customer records
- **Content:** customer demographics, household details, purchase behaviour and campaign response
- **Source:** [add dataset name / link here]

## Approach

### 1. Data Cleaning and Validation
- Ran 25 data quality checks (missing values, duplicates, invalid ranges, inconsistent categories)
- Cleaned and standardised the dataset before analysis

### 2. Feature Engineering
- **RFM features:** Recency, Frequency and Monetary value per customer
- **Tenure:** how long each customer has been with the business
- **Family size:** derived from household information

### 3. Customer Segmentation
- **K-Means clustering** to find natural customer groups
- **RFM segmentation** to label customers such as Champions and Lost Customers

### 4. Hypothesis Testing
- Tested 6 hypotheses with statistical tests (SciPy) to check which customer attributes were linked to campaign acceptance

### 5. Predictive Modelling
- Built **Logistic Regression** and **Random Forest** models to predict campaign acceptance
- Model performance: **ROC-AUC of 0.76 to 0.78**

### 6. Dashboard
- Built a **4-page Power BI dashboard** summarising segments, campaign performance and recommendations

## Key Findings

| Segment | Acceptance rate |
|---|---|
| High-Value customers (41.9% of base) | **21.7%** |
| Standard customers | 10.1% |
| RFM Champions | **33.9%** |
| RFM Lost Customers | 3.8% |

- High-Value customers accepted the Gold Membership campaign at more than **2x** the rate of Standard customers.
- RFM Champions accepted at roughly **9x** the rate of Lost Customers, which shows that recent, frequent and high-spending customers are the best audience.

## Recommendation

Send a follow-up offer to **884 high-spend customers who did not accept** the first campaign. They have strong spending behaviour, so they are the most promising group to convert at a low additional cost.

## Repository Structure

```
├── data/          # raw and cleaned datasets
├── notebooks/     # Python analysis (cleaning, RFM, clustering, modelling)
├── dashboard/     # Power BI file (.pbix) and screenshots
└── README.md
```

> Update this section to match the actual folders and file names in your repository.

## How to Run

1. Clone the repository
   ```bash
   git clone https://github.com/Nikita-DataAnalyst/<repo-name>.git
   ```
2. Install the required libraries
   ```bash
   pip install pandas numpy scipy scikit-learn matplotlib seaborn
   ```
3. Open the notebook in the `notebooks/` folder and run the cells in order.
4. Open the `.pbix` file in Power BI Desktop to explore the dashboard.

## Author

**Nikita Gurjar**
[LinkedIn](https://www.linkedin.com/in/nikita-gurjar-data-analyst/) · [GitHub](https://github.com/Nikita-DataAnalyst)

# Data Quality Audit Report
## Shams Cola — End-to-End Sales Data Analytics Project

## 1. Audit Overview

The purpose of this audit was to assess the quality, consistency, and reliability of the dataset before proceeding with data cleaning and business analysis.

The audit covered:
- Dataset structure and profiling
- Primary and candidate key validation
- Foreign key integrity
- Duplicate records
- Missing values
- Date consistency and coverage
- Numeric and categorical validation
- Selected business rule validation

**Dataset Summary**

| Table | Rows | Columns |
|---|---:|---:|
| Fact_Sales | 2,020,000 | 14 |
| Fact_Visits | 400,000 | 9 |
| Fact_Targets | 10,000 | 3 |
| Fact_Market_Share | 9,800 | 8 |
| Dim_Stores | 2,500 | 9 |
| Dim_Calendar | 1,461 | 6 |
| Dim_Salesmen | 250 | 7 |
| Dim_Products | 128 | 10 |
| Dim_Promotions | 55 | 6 |
| Dim_Geography | 35 | 6 |

The dataset contains approximately 2.44 million records across 10 tables.

---

## 2. Key and Relationship Validation

### Primary and Candidate Keys

All dimension primary keys were validated for uniqueness.

| Table | Candidate Key | Result |
|---|---|---|
| Fact_Sales | Transaction_ID | 20,000 repeated IDs |
| Fact_Visits | Visit_ID | Passed |
| Fact_Targets | Salesman_Key + Target_Month | Passed |
| Fact_Market_Share | Date_Key + Region_Key + Brand_Name | Passed |

Fact_Sales contains 20,000 repeated Transaction_IDs. Further investigation confirmed that:

- All repeated transaction records are identical.
- 20,000 exact duplicate rows were identified.
- No non-identical duplicate records were found.
- Each repeated transaction appears exactly twice.

**Decision:** Remove the 20,000 exact duplicate rows during cleaning. Preserve the original raw dataset.

### Foreign Key Integrity

All tested foreign key relationships were validated.

An initial issue was identified in Fact_Sales:

- 60,232 unmatched Date_Key values.
- The issue was caused by inconsistent date formats rather than missing calendar records.

After date normalization:

- All 2,020,000 dates were successfully parsed.
- No invalid or missing dates remained.
- Zero unmatched dates remained.

All other tested foreign key relationships had zero unmatched records.

**Decision:** Standardize Fact_Sales dates during cleaning. No foreign key corrections are currently required.

---

## 3. Missing Values Analysis

### Fact_Sales

| Column | Missing Values | Assessment |
|---|---:|---|
| Return_Reason | 1,939,311 | Expected |
| Other columns | 0 | Passed |

Further investigation confirmed that all missing Return_Reason values belong to records where Qty_Returned = 0.

All 80,689 records with positive returned quantities have a recorded return reason.

Return reasons among returned records:

| Return Reason | Records |
|---|---:|
| Expired | 27,029 |
| Wrong Order | 26,861 |
| Damaged | 26,799 |

**Decision:** Preserve missing Return_Reason values. They represent cases where no return occurred, rather than incomplete data.

### Dim_Salesmen

16 out of 250 records have missing Supervisor_Name values.

| Position | Missing Supervisors | Missing % Within Position |
|---|---:|---:|
| Pre-Seller | 9 | 10.23% |
| Van-Seller | 5 | 5.81% |
| Key Account Manager | 2 | 2.63% |
| **Total** | **16** | **6.40%** |

Additional investigation of hiring dates, commission rates, and sales tools did not reveal a clear explanation for these missing values.

**Decision:** Preserve the missing supervisor names. Do not infer or invent replacements.

### Other Tables

No missing values were identified in:

- Fact_Visits
- Fact_Targets
- Fact_Market_Share
- Dim_Calendar
- Dim_Geography
- Dim_Products
- Dim_Promotions
- Dim_Stores

---

## 4. Date Coverage and Consistency

Dim_Calendar contains 1,461 unique dates covering:

- Start Date: 2023-01-01
- End Date: 2026-12-31

Fact_Sales and Fact_Visits share the same observed daily coverage:

- 1,187 distinct dates.
- 40 observed months.
- No missing daily dates within the observed range.

Fact_Targets and Fact_Market_Share each cover 40 continuous months.

No dates outside the calendar dimension were identified.

**Decision:** Date coverage and calendar relationships passed the tested checks.

---

## 5. Fact Tables Business Rule Validation

### Fact_Sales

Numeric columns were checked for missing values, negative values, and unexpected zeros.

No missing or negative values were found in the main sales measures.

Selected business rules:

| Business Rule | Violations |
|---|---:|
| Qty_Returned <= Quantity_Cases | 2,104 |
| Discount_Amount <= Gross_Sales | 0 |
| Net_Sales = Gross_Sales - Discount_Amount | 0 |
| Gross_Sales consistency with product pricing | 0 |
| COGS consistency with product unit cost | 0 |

The 2,104 records where returned quantities exceed sold quantities were investigated.

Their return reasons were:

| Return Reason | Records |
|---|---:|
| Expired | 718 |
| Damaged | 707 |
| Wrong Order | 679 |

**Decision:** Preserve these records until their business meaning is clarified. Do not automatically modify or delete them.

All other tested sales calculations and pricing checks passed.

### Fact_Visits

Numeric and categorical fields were reviewed.

| Column | Key Finding |
|---|---|
| Visit_Duration_Minutes | 5–59 minutes; no invalid values |
| GPS_Distance_Check_Meters | 378 zero values; no negative values |
| OOS_Items_Count | 320,132 zero values; no negative values |

Categorical distributions:

| Is_Ordered | Count |
|---|---:|
| 1 | 259,845 |
| 0 | 140,155 |

| Visit_Type | Count |
|---|---:|
| Scheduled | 319,875 |
| Ad-hoc | 80,125 |

All tested business rules passed:

- Valid Is_Ordered values.
- Valid Visit_Type values.
- Positive visit duration.
- Non-negative GPS distance.
- Non-negative out-of-stock item counts.
- Integer numeric values.

**Decision:** Fact_Visits passed the tested validation rules. Preserve zero values because they can represent valid business outcomes.

### Fact_Targets

Initial profiling and structural checks showed:

- 10,000 records.
- 250 unique salesmen.
- 40 target months.
- No missing values.
- No zero or negative targets.
- No duplicate Salesman_Key + Target_Month combinations.
- No unmatched foreign keys.

Target amount statistics:

| Metric | Value |
|---|---:|
| Mean | 300,156.66 EGP |
| Median | 300,919 EGP |
| Minimum | 100,016 EGP |
| Maximum | 499,953 EGP |

**Decision:** Initial profiling and structural validation passed. Deeper monthly target consistency analysis was not performed.

### Fact_Market_Share

Initial profiling and structural validation showed:

- 9,800 records.
- 40 unique months.
- 35 regions.
- 7 brands.
- No missing values.
- No duplicate Date_Key + Region_Key + Brand_Name combinations.
- No unmatched foreign keys.
- No zero or negative values in the checked numeric columns.

Selected numeric ranges:

| Column | Minimum | Maximum |
|---|---:|---:|
| Volume_Share_% | 2.01 | 40.00 |
| Value_Share_% | 1.67 | 47.49 |
| Competitor_Price | 10.00 | 30.00 |
| Shelf_Space_Share | 5.00 | 50.00 |

**Decision:** Initial profiling and structural validation passed. Comprehensive market-share business rule validation was not performed.

---

## 6. Dimension Tables Review

| Dimension | Rows | Missing Values | Assessment |
|---|---:|---:|---|
| Dim_Calendar | 1,461 | 0 | Passed |
| Dim_Geography | 35 | 0 | Passed |
| Dim_Products | 128 | 0 | Passed |
| Dim_Promotions | 55 | 0 | Passed |
| Dim_Salesmen | 250 | 16 | Preserved missing supervisors |
| Dim_Stores | 2,500 | 0 | Passed |

### Dim_Products

- No missing values.
- Product names were unique.
- Unit_Cost ranged from 9 to 22.
- Standard_Price ranged from 15 to 30.
- Zero products had Unit_Cost greater than or equal to Standard_Price.

**Decision:** Product data passed the tested checks.

### Dim_Stores

- No missing values.
- Store attributes and geographic coordinates were reviewed.
- Channel distribution was relatively balanced:
  - Traditional Trade: 842
  - Modern Trade: 833
  - HORECA: 825

**Decision:** No obvious issues were identified during initial profiling.

### Dim_Promotions

- No missing values.
- Discount_Percentage ranged from 0% to 29%.
- Promo_Budget ranged from 0 to 763,396.
- Min_Qty_To_Apply ranged from 1 to 10.

The No Promo record has a zero discount and zero budget, as expected.

**Decision:** No obvious issues were identified during initial profiling.

### Dim_Geography

- 35 geographic regions.
- No missing values.
- Region_Key values ranged from 1 to 35.
- Province, City, Territory, Population_Density, and Warehouse_Name were reviewed.

**Decision:** No obvious issues were identified during initial profiling.

### Dim_Calendar

- 1,461 unique dates.
- Continuous daily coverage from 2023-01-01 to 2026-12-31.
- No invalid dates.

**Decision:** Passed the tested checks.

---

## 7. Data Quality Decisions

| Finding | Decision | Planned Action |
|---|---|---|
| 20,000 exact duplicate sales rows | Confirmed duplicates | Remove during cleaning |
| Inconsistent Fact_Sales date formats | Formatting issue | Standardize dates |
| Missing Return_Reason | Structurally expected | Preserve |
| 16 missing Supervisor_Name values | Unexplained missing values | Preserve |
| 2,104 returned quantities exceeding sold quantities | Requires business clarification | Preserve and document |
| Zero GPS distances and OOS counts | Potentially valid values | Preserve |
| Fact_Targets and Fact_Market_Share | Initial checks passed | No immediate correction |

---

## 8. Audit Conclusion

The dataset passed most of the structural and validation checks performed.

The main issues requiring attention during the cleaning stage are:

1. Removing 20,000 exact duplicate records from Fact_Sales.
2. Standardizing inconsistent date formats in Fact_Sales.
3. Preserving expected missing values in Return_Reason.
4. Preserving the 16 missing Supervisor_Name values.
5. Keeping the 2,104 unusual return records unchanged until their business meaning is clarified.

No automatic replacement of missing values or deletion of suspicious records is recommended beyond the confirmed exact duplicates.

**Overall Conclusion:** The dataset is suitable to proceed to the data cleaning stage, with the identified issues documented and handled according to the decisions above.

*Note: "Passed" refers to the specific checks performed during this audit, not an exhaustive validation of every possible business rule.*

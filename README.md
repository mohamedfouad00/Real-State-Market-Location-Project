# Real Estate Market & Valuation Analytics

![Status](https://img.shields.io/badge/Status-Completed-556B2F?style=for-the-badge&logo=github&logoColor=white)
![Tools](https://img.shields.io/badge/Tools-Power%20BI%20%7C%20Excel-9E3B33?style=for-the-badge&logo=microsoftpowerbi&logoColor=white)
![Database](https://img.shields.io/badge/Database-SQL%20Server-2F3E46?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
![Language](https://img.shields.io/badge/Language-Python-3D5A45?style=for-the-badge&logo=python&logoColor=white)

A comprehensive residential real estate analytics solution evaluating market liquidity, micro-market pricing elasticity, structural footprint valuation, and regional capital concentration across **9,480 closed residential transactions ($5.40B realized sales volume, 2000–2022)** using Python, SQL Server, Power BI (with DAX Time Intelligence & Q&A), Excel, and dimensional modeling (Star Schema).

---

## Project Overview

This project transforms over **407,890 raw realtor listings** into a cleaned, deduplicated analytical dataset of **9,480 residential property transactions** and delivers an executive-ready BI suite covering temporal market cycles, structural valuation density, bedroom pricing elasticity, and geographic capital allocation across US Northeast markets.

**Key Metrics:**
- **9,480** Houses Sold (2000–2022)
- **$5.40B** (`$5bn`) Total Realized Sales Volume (`$5,404,789,738`)
- **$570K** Average Property Valuation
- **$291 / sq ft** Average Price per Square Foot
- **1,969 sq ft** (`2K`) Average House Footprint
- **79.95%** Top 3 States Market Share (Massachusetts, Connecticut, Rhode Island)

---

## Navigation Pane

- **New to this project?** → [Getting Started](#getting-started)
- **Want dashboards?** → [Dashboards](#dashboards)
- **Looking for insights?** → [Key Insights](#key-insights)
- **Interested in the data model?** → [Data Model & DAX](#data-model--dax)
- **Want SQL analysis?** → [SQL Queries](#sql-queries)
- **Want the data pipeline?** → [Python Data Cleaning & EDA](#python-data-cleaning--eda)
- **Want strategic takeaways?** → [Business Recommendations](#business-recommendations)
- **Need tech details?** → [Tech Stack](#tech-stack)
- **Looking for the executive report?** → [Reference Resources](#reference-resources)
- **Contact information?** → [Support & Contact](#support--contact)

---

## Key Insights

### 1. Capital Concentration by Property Size Tier

Properties were segmented into three structural tiers based on square footage (`Size_Status`): **Small House (≤ 2,000 sq ft)**, **Medium House (2,000 – 7,000 sq ft)**, and **Large House (≥ 7,000 sq ft)**.

| Size Tier | Structural Range | Total Sales Volume | Market Share | Realized Price / Sq Ft |
|---|---|---|---|---|
| **Medium House** | **2,000 – 7,000 sq ft** | **$2,856,148,098** (`$2,856M`) | **52.84%** | **$298 / sq ft** |
| **Small House** | ≤ 2,000 sq ft | $2,272,225,741 (`$2,272M`) | 42.04% | $284 / sq ft |
| **Large House** | ≥ 7,000 sq ft | $276,415,899 (`$276M`) | 5.11% | $345 / sq ft |
| **Total Market** | **All Categories** | **$5,404,789,738** (`$5.40B`) | **100.00%** | **$291 / sq ft** |

**Insight:** Medium and Small properties jointly represent **94.88%** of all realized capital flow, anchoring market liquidity. Large luxury estates (≥ 7,000 sq ft) account for only 5.11% of total volume yet command the highest unit-area realization (**$345/sq ft**) with dramatically wider pricing dispersion ($5M–$17.5M+), driven by location prestige rather than raw square footage alone.

---

### 2. Bedroom Pricing Elasticity & The 5-Bedroom Anomaly

Rather than scaling monotonically with room count, average realized valuation exhibits sharp inflection points across bedroom configurations:

| Bedroom Count | Average Realized Price | Strategic Market Role |
|---|---|---|
| **1 Bedroom** | $420,000 (`$0.42M`) | Urban starter / rental investor product |
| **2 Bedrooms** | $540,000 (`$0.54M`) | Young professional / high-turnover segment |
| **3 Bedrooms** | $1,000,000 (`$1.00M`) | Primary family benchmark (crosses $1M threshold) |
| **4 Bedrooms** | **$1,100,000** (`$1.10M`) | **Peak Market Realization** — optimal affluent family layout |
| **5 Bedrooms** | $600,000 (`$0.60M`) | **Anomaly Tier** — pronounced pricing compression (-45.5% vs. 4BR) |
| **6 Bedrooms** | $960,000 (`$0.96M`) | Rebound into multi-acre estate luxury tier |
| **7 Bedrooms** | $660,000 (`$0.66M`) | Niche multi-generational / specialized format |
| **8 Bedrooms** | $800,000 (`$0.80M`) | Compound estates / historical holdings |

**Insight:** Valuation peaks at **4 bedrooms ($1.10M)** and **3 bedrooms ($1.00M)**. The sharp drop at **5 bedrooms ($600K)** highlights an operational mispricing anomaly — typically older subdivision homes with cramped room divisions and fewer dedicated ensuite bathrooms — creating a prime value-add renovation opportunity.

---

### 3. Temporal Market Cycles & Structural Shrinking (2000–2022)

| Market Phase | Period | Key Milestone |
|---|---|---|
| **Pre-Crisis Expansion** | 2000 – 2005 | Peaked in **2005** at **$394.78M** (`$395M`, 566 homes sold) |
| **Post-2008 Contraction** | 2006 – 2011 | Troughed in **2011** at **$133.79M** (`$134M`, 205 homes sold; -66.1% from peak) |
| **Gradual Recovery** | 2012 – 2018 | Steady climb from $147M (2013) back above $308M (2018) |
| **Post-Pandemic Surge** | 2019 – 2021 | Volume hit an all-time high of **738 homes** in **2021** (**$372.72M** sales) |
| **Partial-Year Cutoff** | 2022 | **151 homes** / **$100.23M** — flagged as partial-year data extraction cutoff |

**Insight:** While sales volume rebounded above 2005 peaks in 2021 (738 vs. 566 units), average property footprints trended steadily downward over two decades — compressing from **2,194 sq ft in 2000** to **1,869 sq ft in 2022** (with a trough of **1,812 sq ft in 2011**). Buyers are paying higher prices per square foot for more compact footprints.

---

### 4. Geographic Concentration (States & Top Cities)

**Sales Volume by State (2000–2022)**

| Rank | State | Total Sales Volume | Market Share | Avg House Size (sq ft) |
|---|---|---|---|---|
| 1 | **Massachusetts** | **$2,392,487,933** (`$2,392M`) | **44.27%** | 1,989 |
| 2 | **Connecticut** | **$1,237,731,467** (`$1,238M`) | **22.90%** | 1,848 |
| 3 | **Rhode Island** | **$690,688,084** (`$691M`) | **12.78%** | 1,952 |
| 4 | New Hampshire | $441,542,170 (`$442M`) | 8.17% | 2,176 |
| 5 | New York | $246,274,833 (`$246M`) | 4.56% | 2,170 |
| 6 | Vermont | $205,070,928 (`$205M`) | 3.79% | 2,211 |
| 7 | Maine | $179,028,883 (`$179M`) | 3.31% | 2,006 |
| 8 | Virgin Islands | $7,849,000 (`$8M`) | 0.15% | 4,800 |
| 9 | Puerto Rico | $2,619,300 (`$3M`) | 0.05% | 2,146 |
| 10 | Georgia | $1,497,140 (`$1M`) | 0.03% | 3,298 |

**Top Performing Cities by Realized Sales:**
- **Boston, MA:** **$532.90M** (`$533M`, 386 homes sold — #1 in both revenue and unit volume)
- **Nantucket, MA:** **$102.98M** (high-ticket coastal luxury enclave)
- **Providence, RI:** **$96.54M** (`$97M`, 231 homes sold)
- **Montauk, NY:** **$83.43M** (ultra-luxury coastal trophy market)
- **Brookline, MA:** **$80.72M** (affluent Greater Boston suburb)

**Insight:** Capital turnover is heavily concentrated in New England — **Massachusetts alone drives 44.27%** of total sales, and the **top 3 states (MA, CT, RI) control 79.95% ($4.32B)** of the entire portfolio. Boston alone generates nearly 10% of all realized market volume across the dataset.

---

## Dashboards

### 1. Home Overview Dashboard (Power BI)
![Home Overview Dashboard](Dashboards/Home.png)

**Purpose:** Executive KPI overview tracking cumulative sales volume, transaction velocity, and structural footprint trends over time (2000–2022)
**Key Metrics:** Houses Sold (9,480), Avg Price ($570K), Avg Price per Sq Ft ($291), Avg House Size (2K), Total Sales ($5bn), Yearly Houses Sold, Yearly Total Sales Trend, Avg House Size by Year, Dynamic Slicers (City, Size Status, Time Model, Year), Natural Language Q&A bar

---

### 2. Pricing Insights Dashboard (Power BI)
![Pricing Insights Dashboard](Dashboards/Pricing_Insights.png)

**Purpose:** Micro-market pricing elasticity analysis examining structural footprint dispersion, size tier shares, and bedroom valuation inflection points
**Key Metrics:** House Size vs. Price Scatter Plot (segmented by Small / Medium / Large House), Size Status Sales Donut ($2,856M / $2,272M / $276M), Beds/Baths/Bedrooms Distribution Curves, Average Sales by Bedroom Count (1–8 BR)

---

### 3. Geographic Sales Dashboard (Power BI)
![Geographic Sales Dashboard](Dashboards/Geographic_Sales.png)

**Purpose:** Spatial capital distribution and metropolitan liquidity benchmarking across states and top-performing cities
**Key Metrics:** Interactive Azure Geographic Map of City Sales, Top Cities Combo Chart (Sales Value vs. Houses Sold: Boston, Providence, Manchester, Bristol, Waterbury), State Sales Ranking Bar Chart (Massachusetts $2,392M → Georgia $1M)

---

### 4. Excel Interactive Dashboard
![Excel Interactive Dashboard](Dashboards/Excel.png)

**Purpose:** Self-service analytical dashboard for leadership with dynamic size-tier filtering and full state/city benchmarking
**Features:** Top KPI banner (Total Sales `$5,404,789,738`, Peak Year `2005`, Top City `Boston`, Avg Size `1,969.16 sq ft`, Houses `9,480`), State Sales vs. Avg House Size combo chart, Size Status donut breakdown, 2000–2022 Yearly Sales trend line, Top 5 Cities bar chart, and interactive Size Status slicers

---

### 5. Executive PDF Report
📄 **[Real Estate Executive Performance Report (PDF)](Real_Estate_Executive_Performance_Report.pdf)**

**Purpose:** Board-ready strategic investment report summarizing market benchmarks, valuation elasticity, geographic clusters, and a capital allocation roadmap
**Contents:** Executive scorecard, size tier capital concentration, structural footprint vs. price modeling, bedroom pricing elasticity, metropolitan cluster strategy, and investment roadmap

---

## Data Model & DAX

### Dimensional Architecture (Star Schema)

| Table | Type | Purpose |
|---|---|---|
| `Fact_Real_Estate_Sales` | Fact | Transactional property sales — one row per closed home sale (9,480 rows) |
| `Dim_Location` | Dimension | Geographic hierarchy (`State` → `City` → `Zip_Code`) |
| `Dim_Size_Status` | Dimension | Structural tier classification (`Small House`, `Medium House`, `Large House`) |
| `Dim_Date` | Dimension | Calendar hierarchy (`Year`, `Quarter`, `Month`, `Sold_Date`) for Time Intelligence |
| `Time_Model` | Calculation Group / Parameter | Dynamic time comparison switcher across dashboard visuals |
| `Measures` | Measure Table | Centralized DAX KPIs (Total Sales, Avg Price, Avg Price/SqFt, YoY Growth %, Market Share %) |

### Sample DAX Measures

```dax
Total Sales =
SUM ( Fact_Real_Estate_Sales[Price] )

Houses Sold =
COUNTROWS ( Fact_Real_Estate_Sales )

Avg Price =
AVERAGE ( Fact_Real_Estate_Sales[Price] )

Avg Price Per Sq Ft =
DIVIDE (
    [Total Sales],
    SUM ( Fact_Real_Estate_Sales[House_Size_s_feet] ),
    0
)

Size Tier Market Share % =
DIVIDE (
    [Total Sales],
    CALCULATE ( [Total Sales], ALL ( Dim_Size_Status[Size_Status] ) ),
    0
)

YoY Sales Growth % =
VAR CurrentYearSales = [Total Sales]
VAR PriorYearSales =
    CALCULATE ( [Total Sales], SAMEPERIODLASTYEAR ( Dim_Date[Date] ) )
RETURN
    DIVIDE ( CurrentYearSales - PriorYearSales, PriorYearSales, 0 )
```

---

## SQL Queries

All analytical queries are maintained in [`SQL/Analytical_Queries.sql`](SQL/Analytical_Queries.sql). Below are the core SQL Server analyses powering the project:

### 1. Capital Concentration by Property Size Tier (Window Function)
```sql
SELECT
    [Size_Status],
    COUNT(*)                                        AS Houses_Sold,
    SUM([Price])                                    AS Total_Sales,
    ROUND(SUM([Price]) * 100.0
          / SUM(SUM([Price])) OVER (), 2)           AS Sales_Share_Pct,
    ROUND(AVG([Price]), 2)                          AS Avg_Price,
    ROUND(SUM([Price]) * 1.0
          / NULLIF(SUM([House_Size_s_feet]), 0), 2) AS Price_Per_SqFt
FROM [dbo].[R_Estatee]
WHERE [Year] >= 2000
GROUP BY [Size_Status]
ORDER BY Total_Sales DESC;
```
**Output:** Medium Houses lead with $2,856M (52.84%), followed by Small Houses at $2,272M (42.04%) and Large Luxury Houses at $276M (5.11%).

---

### 2. Bedroom Pricing Elasticity & Marginal Valuation (CTE + LAG)
```sql
WITH Bedroom_Stats AS (
    SELECT
        [No_Bedrooms],
        COUNT(*)               AS Houses_Sold,
        ROUND(AVG([Price]), 2) AS Avg_Price,
        SUM([Price])           AS Total_Sales
    FROM [dbo].[R_Estatee]
    WHERE [Year] >= 2000
    GROUP BY [No_Bedrooms]
)
SELECT
    [No_Bedrooms],
    Houses_Sold,
    Avg_Price,
    LAG(Avg_Price) OVER (ORDER BY [No_Bedrooms]) AS Prev_Tier_Avg_Price,
    ROUND(
        (Avg_Price - LAG(Avg_Price) OVER (ORDER BY [No_Bedrooms])) * 100.0
        / NULLIF(LAG(Avg_Price) OVER (ORDER BY [No_Bedrooms]), 0), 2
    ) AS Marginal_Price_Change_Pct
FROM Bedroom_Stats
ORDER BY [No_Bedrooms];
```
**Output:** Confirms peak average valuation at 4 bedrooms ($1.10M) and flags the -45.5% marginal drop at 5 bedrooms ($600K) before rebounding at 6 bedrooms ($960K).

---

### 3. State Market Concentration with Cumulative Share (Pareto Analysis)
```sql
WITH State_Sales AS (
    SELECT
        [State],
        COUNT(*)                           AS Total_Houses,
        SUM([Price])                       AS Total_Sales,
        ROUND(AVG([House_Size_s_feet]), 2) AS Avg_House_Size
    FROM [dbo].[R_Estatee]
    WHERE [Year] >= 2000
    GROUP BY [State]
)
SELECT
    [State],
    Total_Houses,
    Total_Sales,
    Avg_House_Size,
    ROUND(Total_Sales * 100.0 / SUM(Total_Sales) OVER (), 2) AS Market_Share_Pct,
    ROUND(SUM(Total_Sales) OVER (ORDER BY Total_Sales DESC
          ROWS UNBOUNDED PRECEDING) * 100.0
          / SUM(Total_Sales) OVER (), 2)                     AS Cumulative_Share_Pct,
    RANK() OVER (ORDER BY Total_Sales DESC)                  AS State_Rank
FROM State_Sales
ORDER BY Total_Sales DESC;
```
**Output:** Massachusetts ranks #1 with 44.27% share ($2,392M); cumulative share crosses 79.95% at rank 3 (MA, CT, RI).

---

### 4. Yearly Sales Momentum & 3-Year Rolling Average (CTE + Moving Window)
```sql
WITH Yearly_Summary AS (
    SELECT
        [Year],
        COUNT(*)                           AS Houses_Sold,
        SUM([Price])                       AS Yearly_Sales,
        ROUND(AVG([House_Size_s_feet]), 2) AS Avg_House_Size
    FROM [dbo].[R_Estatee]
    WHERE [Year] >= 2000
    GROUP BY [Year]
)
SELECT
    [Year],
    Houses_Sold,
    Yearly_Sales,
    Avg_House_Size,
    ROUND(
        (Yearly_Sales - LAG(Yearly_Sales) OVER (ORDER BY [Year])) * 100.0
        / NULLIF(LAG(Yearly_Sales) OVER (ORDER BY [Year]), 0), 2
    ) AS YoY_Sales_Growth_Pct,
    ROUND(AVG(Yearly_Sales) OVER (
        ORDER BY [Year]
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ), 2) AS Rolling_3Yr_Avg_Sales
FROM Yearly_Summary
ORDER BY [Year];
```
**Output:** Tracks the 2005 peak ($394.78M), the 2011 trough ($133.79M), the 2021 volume surge (738 homes / $372.72M), and smooths multi-year volatility via a 3-year moving average.

---

### 5. Top Cities Ranked Within State (Partitioned Ranking)
```sql
WITH City_Sales AS (
    SELECT
        [State],
        [City],
        COUNT(*)               AS Houses_Sold,
        SUM([Price])           AS Total_Sales,
        ROUND(AVG([Price]), 2) AS Avg_Price
    FROM [dbo].[R_Estatee]
    WHERE [Year] >= 2000
    GROUP BY [State], [City]
)
SELECT TOP (10)
    [City],
    [State],
    Houses_Sold,
    Total_Sales,
    Avg_Price,
    ROW_NUMBER() OVER (PARTITION BY [State] ORDER BY Total_Sales DESC) AS Rank_In_State
FROM City_Sales
ORDER BY Total_Sales DESC;
```
**Output:** Boston leads Massachusetts and the entire dataset ($532.90M across 386 homes); Providence leads Rhode Island ($96.54M across 231 homes); Montauk leads New York ($83.43M).

---

### 6. Property Price Range Distribution (CASE Segmentation)
```sql
WITH PriceRanges AS (
    SELECT
        CASE
            WHEN [Price] < 1000000                     THEN 'Under $1M'
            WHEN [Price] BETWEEN 1000000  AND 4999999  THEN '$1M - $5M'
            WHEN [Price] BETWEEN 5000000  AND 9999999  THEN '$5M - $10M'
            WHEN [Price] BETWEEN 10000000 AND 14999999 THEN '$10M - $15M'
            ELSE '$15M and Above'
        END AS Price_Range,
        [Price]
    FROM [dbo].[R_Estatee]
    WHERE [Year] >= 2000
)
SELECT
    Price_Range,
    COUNT(*)                                           AS Number_Of_Houses,
    SUM([Price])                                       AS Total_Sales,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS Unit_Share_Pct
FROM PriceRanges
GROUP BY Price_Range
ORDER BY Number_Of_Houses DESC;
```
**Output:** Segments inventory across five valuation brackets to separate mainstream residential liquidity (Under $1M) from upper-tier and trophy estates ($10M–$15M+).

---

## Python Data Cleaning & EDA

The end-to-end preprocessing and exploratory analysis pipeline is documented in [`Real State Sales Project.ipynb`](Real%20State%20Sales%20Project.ipynb):

| Pipeline Stage | Records Remaining | Key Transformation |
|---|---|---|
| **1. Raw Ingestion** | 407,890 rows × 11 cols | Loaded `realtor-data.csv`, ran automated profiling (`Sweetviz`) |
| **2. Null Handling** | 133,333 rows × 9 cols | Dropped `status` / `acre_lot`; removed nulls in core valuation & date fields |
| **3. Deduplication** | 11,676 rows × 9 cols | Removed 371,626 raw duplicates using composite property-transaction key |
| **4. Outlier Filtering** | 11,628 rows × 9 cols | Applied IQR/domain bounds (`No.Beds ≤ 20`, `No.Bedrooms ≤ 10`, `Size ≤ 10K sq ft`, `Price ≤ $20M`) |
| **5. Feature Engineering** | **9,480 rows × 11 cols** | Parsed `Sold_Date`, extracted `Year ≥ 2000`, engineered `Size_Status` tiers |

---

## Business Recommendations

### High Priority

1. **Overweight the 3-to-4 Bedroom Core Portfolio**
   3- and 4-bedroom properties capture peak pricing power ($1.00M–$1.10M) and the strongest market liquidity. Allocate ~60% of acquisition or development capital to this segment.

2. **Target the 2,000–3,200 Sq Ft Sweet Spot**
   Medium properties account for 52.84% of market capital ($2.86B) with tight, predictable valuation density (~$298/sq ft) and avoid the extended Days-on-Market (DOM) risk seen in estates above 7,000 sq ft.

3. **Reposition Mispriced 5-Bedroom Anomaly Assets**
   5-bedroom homes trade at a steep discount ($600K vs. $1.10M for 4BR). Investors should pursue opportunistic buyouts and reconfigure underutilized 5th bedrooms into luxury primary ensuites or home offices to unlock ~$300K–$400K in valuation uplift.

### Medium Priority

4. **Concentrate Capital in Core New England Corridors**
   With Massachusetts, Connecticut, and Rhode Island generating 79.95% of total sales volume, prioritize brokerage capacity and inventory acquisition around high-liquidity hubs (Boston, Providence, Brookline) rather than diluting focus across low-volume states.

5. **Design for Compact, High-Efficiency Footprints**
   With average house size declining steadily from 2,194 sq ft (2000) to 1,869 sq ft (2022), modernize floor plans to maximize usable living space and price-per-square-foot efficiency rather than raw square footage.

### Lower Priority

6. **Separate Partial-Year 2022 Data in Executive Forecasting**
   Explicitly exclude or annualize 2022 (151 homes / $100.23M) when building multi-year forecasting models so the partial-year extraction cutoff is not misinterpreted as a demand collapse.

---

## Tech Stack

| Component | Technology |
|---|---|
| **Data Cleaning & EDA** | Python (`pandas`, `numpy`, `matplotlib`, `seaborn`, `pyjanitor`, `missingno`, `sweetviz`) |
| **Database** | SQL Server 2019+ (T-SQL) |
| **Dashboards** | Power BI Desktop (Azure Maps, DAX Time Intelligence, Q&A) |
| **Self-Service BI** | Microsoft Excel (Power Query, Pivot Tables, Macros, Slicers) |
| **Modeling** | Dimensional Star Schema |
| **Executive Reporting** | Markdown / PDF Report |

---

## Getting Started

### Prerequisites
- Python 3.9+ with Jupyter Notebook (`pandas`, `numpy`, `matplotlib`, `seaborn`)
- SQL Server 2019 or higher
- Power BI Desktop
- Microsoft Excel 2016 or higher

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/mohamedfouad00/Real-State-Market-Location-Project.git
cd Real-State-Market-Location-Project
```

2. **Run Python EDA & Cleaning**
   - Place the raw `realtor-data.csv` dataset in the project root
   - Open and run `Real State Sales Project.ipynb` to reproduce the cleaned dataset (9,480 records) and exploratory visualizations

3. **Set up SQL Server**
   - Create the `Real_Estate` database and load the cleaned table into `[dbo].[R_Estatee]`
   - Run queries in [`SQL/Analytical_Queries.sql`](SQL/Analytical_Queries.sql)

4. **Explore Dashboards & Executive Report**
   - Review the visual dashboard snapshots in `Dashboards/`
   - Read [`Real_Estate_Executive_Performance_Report.pdf`](Real_Estate_Executive_Performance_Report.pdf) for the full strategic investment breakdown

---

## Project Structure

```text
Real-State-Market-Location-Project/
├── Dashboards/
│   ├── Home.png
│   ├── Pricing_Insights.png
│   ├── Geographic_Sales.png
│   └── Excel.png
├── SQL/
│   └── Analytical_Queries.sql
├── Real State Sales Project.ipynb
├── Real_Estate_Executive_Performance_Report.pdf
├── README.md
└── .gitignore
```

---

## Reference Resources

- [Power BI Live Reports](https://app.powerbi.com/view?r=eyJrIjoiYzQ0NzkyOGYtOTdkYy00M2E5LThiMTQtM2VkYzBiYmQzM2RiIiwidCI6ImMzMGI1NDRmLWJhMTgtNGUyYy04YjllLTdmYWU5ZmU5NWUzYSJ9)
- [Real Estate Executive Performance Report (PDF)](Real_Estate_Executive_Performance_Report.pdf)
- [Python EDA & Data Cleaning Notebook](Real%20State%20Sales%20Project.ipynb)
- [SQL Server Analytical Queries](SQL/Analytical_Queries.sql)
- [Star Schema Design — Wikipedia](https://en.wikipedia.org/wiki/Star_schema)

---

## Support & Contact

**Project Author:** Mohamed Fouad  
**Role:** BI & Analytics Engineer  
**Email:** m.fouad.business002@gmail.com  
**LinkedIn:** [Mohamed Fouad](https://linkedin.com/in/mohamed-fouad-88608424b)  
**GitHub:** [@mohamedfouad00](https://github.com/mohamedfouad00)

---

## License

This project is provided as-is for educational and business analytical purposes.

---

## Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

---

**Last Updated:** 2026  
**Data Period:** 2000 – 2022 (23 Years)  
**Dataset:** US Residential Real Estate Sales (9,480 cleaned transactions from 407,890 raw listings)

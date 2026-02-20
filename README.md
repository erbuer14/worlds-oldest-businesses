# The World’s Oldest Businesses: Global Longevity Analysis

## Overview

What allows some businesses to survive for centuries while most fail within decades?

This project analyzes a cleaned dataset identifying the oldest continuously operating company in nearly every country. Using SQL, the analysis explores geographic longevity patterns, data completeness, and industry survival trends across continents.

---

## Business Questions

1. **What is the oldest business on each continent?**  
   Output: `oldest_business_continent`  
   Columns: continent, country, business, year_founded  

2. **How many countries per continent lack oldest-business data?**  
   Includes evaluation before and after adding `new_businesses`.  
   Output: `count_missing`  
   Columns: continent, countries_without_businesses  

3. **Which business categories last the longest — and where?**  
   Identifies the oldest founding year for each continent + category combination.  
   Output: `oldest_by_continent_category`  
   Columns: continent, category, year_founded  

---

## Technical Skills Demonstrated

- Multi-table joins  
- Aggregation and grouping  
- Window functions  
- Data completeness auditing  
- Handling missing data  
- Geographic and categorical analysis  

---

## Dataset

Four cleaned relational tables:

- `businesses`
- `new_businesses`
- `countries`
- `categories`

Each table contains standardized country codes and category codes that require joining to produce meaningful insights.

---

## Why This Project Matters

This project demonstrates the ability to:

- Work with normalized relational data  
- Translate open-ended questions into structured SQL queries  
- Audit data quality before drawing conclusions  
- Generate continent-level and industry-level insights  

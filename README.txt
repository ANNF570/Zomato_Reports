=====================================================================
ZOMATO RESTAURANT ANALYTICS
SQL  |  Excel  |  Power BI  |  Tableau
Author : Akif Nehal (GitHub: ANNF570)
=====================================================================

1. PROJECT OVERVIEW
---------------------------------------------------------------------
An analysis of 9,551 Zomato restaurants across 15 countries and 141
cities. The same dataset is explored with four tools to study market
presence, cuisines, pricing, service adoption and restaurant
performance.

Objectives
- Find where restaurants are concentrated.
- Identify popular and highly rated cuisines.
- Understand how price relates to rating.
- Measure online delivery and table booking adoption.
- Flag restaurants that are doing well, have potential, or are at risk.


2. PROJECT FILES
---------------------------------------------------------------------
zomato query.sql                        MySQL KPIs and chart queries
Zomato_Master_Analytics_Dashboard.xlsx  Excel data and dashboards
zomato_Dashboard.pbix                   Power BI report (5 pages)
Zomato_Dashboard.twbx                   Tableau workbook (5 dashboards)
README.txt                              Project description


3. DATASET
---------------------------------------------------------------------
Main table: Fact_Restaurants (9,551 rows, one per restaurant)
Opening dates cover 2010 to 2018.

Key columns
- RestaurantID, RestaurantName
- Country, City, Locality, Latitude, Longitude
- Cuisines
- Price_range (1 to 4), Cost_Range
- Average_Cost_for_two, Currency, Rate_to_INR
- Average_Cost_for_two_INR (cost converted to Indian Rupees)
- Has_Table_booking, Has_Online_delivery, Is_delivering_now
- Rating (whole numbers 1 to 5), Votes
- Opening_Date

Supporting tables: country lookup, currency rates (Dim_Currency) and
calendar (Dim_Calendar).


4. KEY NUMBERS
---------------------------------------------------------------------
Total restaurants ....................... 9,551
Total countries ......................... 15
Total cities ............................ 141
Average rating .......................... 2.91
Average votes ........................... 156.91
Average cost for two (INR) .............. 871.08
Distinct cuisine combinations ........... 1,826
Most common cuisine ..................... North Indian (936)
Online delivery adoption ................ 25.66%
Table booking adoption .................. 12.12%
Restaurants without online delivery ..... 7,100


5. KEY INSIGHTS
---------------------------------------------------------------------
- India has 8,652 restaurants (about 91% of the data), so overall
  averages mostly reflect India.
- New Delhi (5,473), Gurgaon (1,118) and Noida (1,080) are the
  leading cities in India.
- Connaught Place has the most restaurants among New Delhi
  localities (122).
- Higher price ranges have higher average ratings:
  Range 1: 2.39 | Range 2: 3.09 | Range 3: 3.73 | Range 4: 3.85
- Restaurants with online delivery average 3.32, against 2.76
  without it.
- Restaurants with table booking average 3.51, against 2.82
  without it.
These are associations in the data and do not prove that a service
or a higher price causes a better rating.


6. SQL (MySQL)
---------------------------------------------------------------------
The script has a setup section and three categories:
  Category 1 : Overview
  Category 2 : Cuisine & Customer
  Category 3 : Services & Performance

Each KPI and chart query has its own comment.
Concepts used: aggregate functions, COUNT(DISTINCT), GROUP BY,
ORDER BY, LIMIT, CASE WHEN (conditional aggregation), date functions
and CSV loading with LOAD DATA.


7. EXCEL
---------------------------------------------------------------------
- Data sheets: raw data, country, currency, calendar and fact table.
- Three dashboard sheets:
    * Overview
    * Cuisine & Customer
    * Services & Performance
- Built with pivot tables, charts, slicers, KPI values and a data
  model.


8. POWER BI
---------------------------------------------------------------------
Five pages with page navigation buttons and Country / Year slicers:
  1. Market Overview : map, rating category, cities, localities,
                       yearly trend
  2. Cuisine         : top cuisines, ratings, votes, scatter analysis
  3. Pricing         : price range and cost comparison
  4. Services        : online delivery and table booking adoption
  5. Action Board    : top restaurants by votes and rating


9. TABLEAU
---------------------------------------------------------------------
Five dashboards:
  1. Market Overview
  2. Cuisine Intelligence
  3. Pricing & Value Analysis
  4. Service Adoption Analysis
  5. Restaurant Performance & Action Board

Calculated fields include adoption percentages, rating tiers and
performance segments:
  High Performing  : rating 4+, votes 31+, online delivery  (1,053)
  Hidden Potential : rating 4+, votes 31+, no delivery      (2,160)
  At Risk          : rating 2, votes 31+                      (217)


10. HOW TO RUN
---------------------------------------------------------------------
SQL
  1. Open MySQL Workbench.
  2. Create the database zomato_db.
  3. Export the Fact_Restaurants sheet from the Excel file as CSV,
     with Opening_Date formatted as YYYY-MM-DD.
  4. Import it as the table fact_restaurants (Table Data Import
     Wizard). If you use the wizard, skip the SETUP section of the
     script.
  5. Run the queries.

Excel     : open the .xlsx file in Microsoft Excel (desktop).
Power BI  : open the .pbix file in Power BI Desktop.
Tableau   : open the .twbx file in Tableau Desktop or Tableau Public.


11. SKILLS DEMONSTRATED
---------------------------------------------------------------------
Data cleaning and modelling, SQL querying, KPI design, pivot tables,
dashboard design, data visualization and business insight reporting.

=====================================================================

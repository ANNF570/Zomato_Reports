-- =====================================================================
-- ZOMATO ANALYSIS (MySQL)
-- Category 1 : Overview
-- Category 2 : Cuisine & Customer
-- Category 3 : Services & Performance
-- "=>" in a comment shows the expected result.
-- =====================================================================


-- =====================================================================
-- SETUP : database and data load
-- =====================================================================

-- Create and select the database
CREATE DATABASE zomato_db;
USE zomato_db;

-- Allow loading a CSV file from your computer
SET GLOBAL local_infile = 1;

-- Load the CSV (the fact_restaurants table must already exist)
LOAD DATA LOCAL INFILE 'D:/Fact_Restaurants.csv'
INTO TABLE zomato_db.fact_restaurants
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;


-- =====================================================================
-- CATEGORY 1 : OVERVIEW
-- =====================================================================

-- ---------------------------------------------------------------------
-- KPIs
-- ---------------------------------------------------------------------

-- KPI 1.1 : Total restaurants => 9551
SELECT COUNT(DISTINCT RestaurantID) AS total_restaurants
FROM   fact_restaurants;

-- KPI 1.2 : Total cities => 141
SELECT COUNT(DISTINCT City) AS total_cities
FROM   fact_restaurants;

-- KPI 1.3 : Total countries => 15
SELECT COUNT(DISTINCT Country) AS total_countries
FROM   fact_restaurants;

-- KPI 1.4 : Average rating => 2.9051
SELECT AVG(Rating * 1.0) AS average_rating
FROM   fact_restaurants;

-- ---------------------------------------------------------------------
-- Chart queries
-- ---------------------------------------------------------------------

-- Query 1.1 : Restaurants by country (bar / map chart)
SELECT   Country,
         COUNT(DISTINCT RestaurantID) AS total_restaurants
FROM     fact_restaurants
GROUP BY Country
ORDER BY total_restaurants DESC;

-- Query 1.2 : Top 10 cities in India (Excel pivot total for India: 8,052)
SELECT   City,
         COUNT(DISTINCT RestaurantID) AS total_restaurants
FROM     fact_restaurants
WHERE    Country = 'India'
GROUP BY City
ORDER BY total_restaurants DESC
LIMIT 10;

-- Query 1.3 : Top 10 localities in New Delhi (Excel pivot total: 888)
-- Excel lists these 10 alphabetically; here they are sorted by count.
SELECT   Locality,
         COUNT(DISTINCT RestaurantID) AS total_restaurants
FROM     fact_restaurants
WHERE    City = 'New Delhi'
GROUP BY Locality
ORDER BY total_restaurants DESC
LIMIT 10;

-- Query 1.4 : Average rating by country (high to low)
SELECT   Country,
         AVG(Rating * 1.0) AS average_rating
FROM     fact_restaurants
GROUP BY Country
ORDER BY average_rating DESC;


-- =====================================================================
-- CATEGORY 2 : CUISINE & CUSTOMER
-- =====================================================================

-- ---------------------------------------------------------------------
-- KPIs
-- ---------------------------------------------------------------------

-- KPI 2.1 : Total cuisine categories (distinct Cuisines strings) => 1826
SELECT COUNT(DISTINCT Cuisines) AS total_cuisine_categories
FROM   fact_restaurants;

-- KPI 2.2 : Most popular cuisine (most restaurants) => North Indian
SELECT   Cuisines AS most_popular_cuisine
FROM     fact_restaurants
GROUP BY Cuisines
ORDER BY COUNT(DISTINCT RestaurantID) DESC
LIMIT 1;

-- KPI 2.3 : Average votes => 156.91
SELECT AVG(Votes * 1.0) AS average_votes
FROM   fact_restaurants;

-- KPI 2.4 : Average cost for two in INR => 871.08
SELECT AVG(Average_Cost_for_two_INR * 1.0) AS average_cost_inr
FROM   fact_restaurants;

-- KPI 2.5 : Highest rated cuisine => African
-- Many cuisines tie at 5.0, so alphabetical order breaks the tie.
SELECT   Cuisines AS highest_rated_cuisine
FROM     fact_restaurants
GROUP BY Cuisines
ORDER BY AVG(Rating * 1.0) DESC, Cuisines ASC
LIMIT 1;

-- ---------------------------------------------------------------------
-- Chart queries
-- ---------------------------------------------------------------------

-- Query 2.1 : Top 10 cuisines by number of restaurants (bar chart)
SELECT   Cuisines,
         COUNT(DISTINCT RestaurantID) AS total_restaurants
FROM     fact_restaurants
GROUP BY Cuisines
ORDER BY total_restaurants DESC
LIMIT 10;

-- Query 2.2 : Average rating by price range (1 to 4)
SELECT   Price_range,
         AVG(Rating * 1.0) AS average_rating
FROM     fact_restaurants
GROUP BY Price_range
ORDER BY Price_range;

-- Query 2.3 : Average rating and restaurant count by cost range (low to high)
SELECT   Cost_Range,
         AVG(Rating * 1.0)            AS average_rating,
         COUNT(DISTINCT RestaurantID) AS total_restaurants
FROM     fact_restaurants
GROUP BY Cost_Range
ORDER BY MIN(Average_Cost_for_two_INR);

-- Query 2.4 : Cuisine categories by opening year (trend)
SELECT   Opening_Date,
         COUNT(DISTINCT Cuisines) AS total_cuisine_categories
FROM     fact_restaurants
GROUP BY Opening_Date
ORDER BY Opening_Date;


-- =====================================================================
-- CATEGORY 3 : SERVICES & PERFORMANCE
-- =====================================================================

-- ---------------------------------------------------------------------
-- KPIs
-- ---------------------------------------------------------------------

-- KPI 3.1 : Online delivery adoption (as a fraction) => 0.2566
SELECT SUM(CASE WHEN Has_Online_delivery = 'Yes' THEN 1 ELSE 0 END) * 1.0
           / COUNT(DISTINCT RestaurantID) AS online_delivery_adoption_pct
FROM   fact_restaurants;

-- KPI 3.2 : Table booking adoption (as a fraction) => 0.1212
SELECT SUM(CASE WHEN Has_Table_booking = 'Yes' THEN 1 ELSE 0 END) * 1.0
           / COUNT(DISTINCT RestaurantID) AS table_booking_adoption_pct
FROM   fact_restaurants;

-- KPI 3.3 : Restaurants without online delivery => 7100
SELECT SUM(CASE WHEN Has_Online_delivery = 'No' THEN 1 ELSE 0 END)
           AS restaurants_without_online_delivery
FROM   fact_restaurants;

-- ---------------------------------------------------------------------
-- Chart queries
-- ---------------------------------------------------------------------

-- Query 3.1 : Countries and cities by table booking x online delivery
SELECT   Has_Table_booking,
         Has_Online_delivery,
         COUNT(DISTINCT Country) AS total_countries,
         COUNT(DISTINCT City)    AS total_cities
FROM     fact_restaurants
GROUP BY Has_Table_booking, Has_Online_delivery
ORDER BY Has_Table_booking, Has_Online_delivery;

-- Query 3.2 : Online delivery by year (stacked column: No / Yes)
SELECT   Opening_Date,
         SUM(CASE WHEN Has_Online_delivery = 'No'  THEN 1 ELSE 0 END) AS delivery_no,
         SUM(CASE WHEN Has_Online_delivery = 'Yes' THEN 1 ELSE 0 END) AS delivery_yes,
         COUNT(DISTINCT RestaurantID)                                 AS grand_total
FROM     fact_restaurants
GROUP BY Opening_Date
ORDER BY Opening_Date;

-- Query 3.3 : Table booking by year (stacked column: No / Yes)
SELECT   Opening_Date,
         SUM(CASE WHEN Has_Table_booking = 'No'  THEN 1 ELSE 0 END) AS booking_no,
         SUM(CASE WHEN Has_Table_booking = 'Yes' THEN 1 ELSE 0 END) AS booking_yes,
         COUNT(DISTINCT RestaurantID)                               AS grand_total
FROM     fact_restaurants
GROUP BY Opening_Date
ORDER BY Opening_Date;

-- Query 3.4 : Average rating, online delivery Yes vs No => No 2.7624, Yes 3.3186
SELECT   Has_Online_delivery,
         AVG(Rating * 1.0) AS average_rating
FROM     fact_restaurants
GROUP BY Has_Online_delivery;

-- Query 3.5 : Average rating by country, split by online delivery (clustered chart)
SELECT   Country,
         AVG(CASE WHEN Has_Online_delivery = 'No'  THEN Rating * 1.0 END) AS rating_no_delivery,
         AVG(CASE WHEN Has_Online_delivery = 'Yes' THEN Rating * 1.0 END) AS rating_with_delivery,
         AVG(Rating * 1.0)                                                AS rating_overall
FROM     fact_restaurants
GROUP BY Country
ORDER BY Country;

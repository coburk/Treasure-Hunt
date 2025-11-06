-- ============================================
-- EXPANDED QUEST SYSTEM: 115+ PROGRESSIVE QUESTS
-- Organized in 8 Tiers from Beginner to Expert
-- ============================================

-- This expansion provides:
-- - Tier 1: SELECT Fundamentals (15 quests)
-- - Tier 2: WHERE & Filtering (15 quests)
-- - Tier 3: ORDER & LIMIT (10 quests)
-- - Tier 4: DISTINCT & GROUP BY (15 quests)
-- - Tier 5: JOINs Mastery (20 quests)
-- - Tier 6: Advanced Functions (15 quests)
-- - Tier 7: Complex Queries (15 quests)
-- - Tier 8: Real-World Analysis (10+ quests)

-- TIER 1: SELECT FUNDAMENTALS (Level 1-2, 5-25 points)
('Quest_T1_01', 'First Steps: Find All Treasures', 
 'Your first quest! Write a simple SELECT * statement to retrieve all treasures from the database.', 
 'Beginner', 1, 5, 'Use: SELECT * FROM Treasures', NULL, NULL),

('Quest_T1_02', 'Select Specific Columns: Treasure Names Only', 
 'Now let''s be more specific. Select only the TreasureName and Value columns from the Treasures table.', 
 'Beginner', 1, 5, 'Use: SELECT TreasureName, Value FROM Treasures', NULL, NULL),

('Quest_T1_03', 'Count the Treasures',
 'How many treasures exist in the database? Use COUNT(*) to find out.',
 'Beginner', 1, 10, 'Use: SELECT COUNT(*) FROM Treasures', NULL, NULL),

('Quest_T1_04', 'All Locations in the Database',
 'Retrieve all locations. Select LocationName, Region, and Country from the Locations table.',
 'Beginner', 1, 5, 'Use: SELECT LocationName, Region, Country FROM Locations', NULL, NULL),

('Quest_T1_05', 'Meet the Hunters',
 'Get to know our hunters. Select HunterName and Specialty from the Hunters table.',
 'Beginner', 2, 5, 'Use: SELECT HunterName, Specialty FROM Hunters', NULL, NULL),

('Quest_T1_06', 'Treasure Description Details',
 'Get more information about treasures. Select TreasureName, Description, and Category from Treasures.',
 'Beginner', 2, 10, 'Use: SELECT TreasureName, Description, Category FROM Treasures', NULL, NULL),

('Quest_T1_07', 'Hunter Experience Levels',
 'See how experienced our hunters are. Select HunterName and Experience from Hunters.',
 'Beginner', 2, 5, 'Use: SELECT HunterName, Experience FROM Hunters', NULL, NULL),

('Quest_T1_08', 'All Treasure Categories',
 'What types of treasures do we hunt? Select all distinct categories.',
 'Beginner', 2, 10, 'Use: SELECT DISTINCT Category FROM Treasures', NULL, NULL),

('Quest_T1_09', 'Treasure Discovery Year',
 'When were treasures discovered? Select TreasureName and YearDiscovered.',
 'Beginner', 2, 5, 'Use: SELECT TreasureName, YearDiscovered FROM Treasures', NULL, NULL),

('Quest_T1_10', 'Hidden vs Discovered',
 'See which treasures are marked as hidden. Select TreasureName and Hidden status.',
 'Beginner', 2, 10, 'Use: SELECT TreasureName, Hidden FROM Treasures', NULL, NULL),

('Quest_T1_11', 'Complete Treasure Profile',
 'Get the complete picture. Select all columns from Treasures table.',
 'Beginner', 2, 15, 'Use: SELECT * FROM Treasures', NULL, NULL),

('Quest_T1_12', 'Complete Hunter Profile',
 'Learn everything about hunters. Select all columns from Hunters table.',
 'Beginner', 2, 15, 'Use: SELECT * FROM Hunters', NULL, NULL),

('Quest_T1_13', 'Treasure-Location Pairs',
 'Match treasures to their locations. Select TreasureName, Category, and LocationID.',
 'Beginner', 2, 10, 'Use: SELECT TreasureName, Category, LocationID FROM Treasures', NULL, NULL),

('Quest_T1_14', 'Treasure Values Overview',
 'See the value of treasures. Select TreasureName and Value from the table.',
 'Beginner', 2, 5, 'Use: SELECT TreasureName, Value FROM Treasures', NULL, NULL),

('Quest_T1_15', 'Geographic Regions',
 'What regions are we exploring? Select all distinct regions from Locations.',
 'Beginner', 2, 10, 'Use: SELECT DISTINCT Region FROM Locations', NULL, NULL),

-- TIER 2: WHERE & FILTERING (Level 2-3, 10-30 points)
('Quest_T2_01', 'Valuable Treasures: Worth More Than 500',
 'Not all treasures are equally valuable. Find all treasures with a value greater than 500 thousand.',
 'Intermediate', 3, 15, 'Use: WHERE Value > 500', NULL, NULL),

('Quest_T2_02', 'Hidden Treasures Only',
 'Find only the treasures that are still hidden (Hidden = 1).',
 'Intermediate', 3, 15, 'Use: WHERE Hidden = 1', NULL, NULL),

('Quest_T2_03', 'Expert Hunters: Find Specialists',
 'Find hunters who specialize in ''Gems and Jewels''. Use the LIKE operator for pattern matching.',
 'Intermediate', 3, 20, 'Use: WHERE Specialty LIKE ''%Gems%''', NULL, NULL),

('Quest_T2_04', 'Treasures from the 2000s',
 'Find treasures discovered in the 2000s. Select TreasureName and YearDiscovered where year >= 2000 and <= 2009.',
 'Intermediate', 3, 20, 'Use: WHERE YearDiscovered BETWEEN 2000 AND 2009', NULL, NULL),

('Quest_T2_05', 'Low Value Treasures',
 'Find treasures worth less than 100 thousand. How many are there?',
 'Intermediate', 3, 15, 'Use: WHERE Value < 100', NULL, NULL),

('Quest_T2_06', 'Specific Category: Artifacts',
 'Find all treasures in the ''Artifact'' category.',
 'Intermediate', 3, 15, 'Use: WHERE Category = ''Artifact''', NULL, NULL),

('Quest_T2_07', 'Highly Experienced Hunters',
 'Find hunters with more than 20 years of experience.',
 'Intermediate', 3, 15, 'Use: WHERE Experience > 20', NULL, NULL),

('Quest_T2_08', 'Ancient Treasures',
 'Find treasures in the ''Ancient'' category. How many exist?',
 'Intermediate', 3, 15, 'Use: WHERE Category = ''Ancient''', NULL, NULL),

('Quest_T2_09', 'Multiple Conditions: Valuable AND Hidden',
 'Find treasures that are BOTH valuable (> 500) AND still hidden.',
 'Intermediate', 4, 20, 'Use: WHERE Value > 500 AND Hidden = 1', NULL, NULL),

('Quest_T2_10', 'Treasures from Africa',
 'Find all treasures located in Africa by filtering on the Region.',
 'Intermediate', 4, 20, 'Use: WHERE Region = ''Africa''', NULL, NULL),

('Quest_T2_11', 'Not From Asia',
 'Find all treasures NOT in the Asia region.',
 'Intermediate', 4, 20, 'Use: WHERE Region != ''Asia'' or WHERE Region <> ''Asia''', NULL, NULL),

('Quest_T2_12', 'Recent Treasures',
 'Find treasures discovered in 2020 or later.',
 'Intermediate', 4, 20, 'Use: WHERE YearDiscovered >= 2020', NULL, NULL),

('Quest_T2_13', 'Named Search: Find by Hunter Specialty',
 'Find all hunters whose specialty contains "Gold".',
 'Intermediate', 4, 20, 'Use: WHERE Specialty LIKE ''%Gold%''', NULL, NULL),

('Quest_T2_14', 'Medium Value Range',
 'Find treasures worth between 200 and 500 thousand.',
 'Intermediate', 4, 25, 'Use: WHERE Value BETWEEN 200 AND 500', NULL, NULL),

('Quest_T2_15', 'New Hunters: Less Than 5 Years Experience',
 'Find relatively new hunters with less than 5 years of experience.',
 'Intermediate', 4, 20, 'Use: WHERE Experience < 5', NULL, NULL),

-- TIER 3: ORDER & LIMIT (Level 3, 15-35 points)
('Quest_T301', 'Treasures by Value: Highest First',
 'Sort treasures from highest to lowest value. Which is most valuable?',
 'Advanced', 5, 25, 'Use: ORDER BY Value DESC', NULL, NULL),

('Quest_T302', 'Treasures by Value: Lowest First',
 'Sort treasures from lowest to highest value.',
 'Advanced', 5, 25, 'Use: ORDER BY Value ASC', NULL, NULL),

('Quest_T303', 'Top 5 Most Valuable Treasures',
 'Find the 5 most valuable treasures. Combine ORDER BY with LIMIT or TOP.',
 'Advanced', 5, 30, 'Use: ORDER BY Value DESC, TOP 5 or LIMIT 5', NULL, NULL),

('Quest_T304', 'Bottom 10 Least Valuable',
 'Find the 10 least valuable treasures.',
 'Advanced', 5, 25, 'Use: ORDER BY Value ASC, TOP 10', NULL, NULL),

('Quest_T305', 'Oldest Treasures First',
 'Sort treasures by YearDiscovered from earliest to latest.',
 'Advanced', 5, 20, 'Use: ORDER BY YearDiscovered ASC', NULL, NULL),

('Quest_T306', 'Newest Treasures First',
 'Sort treasures by YearDiscovered from most recent to earliest.',
 'Advanced', 5, 20, 'Use: ORDER BY YearDiscovered DESC', NULL, NULL),

('Quest_T307', 'Hunters by Experience: Most First',
 'Sort hunters from most to least experienced.',
 'Advanced', 5, 20, 'Use: ORDER BY Experience DESC', NULL, NULL),

('Quest_T308', 'Skip and Limit: Middle Treasures',
 'Get treasures ranked 6-15 by value (skip top 5, show next 10).',
 'Advanced', 6, 30, 'Use: ORDER BY Value DESC, OFFSET 5 ROWS FETCH NEXT 10 ROWS', NULL, NULL),

('Quest_T309', 'Alphabetical Treasures',
 'Sort treasures alphabetically by name.',
 'Advanced', 6, 20, 'Use: ORDER BY TreasureName ASC', NULL, NULL),

('Quest_T310', 'Reverse Alphabetical',
 'Sort treasures in reverse alphabetical order by name.',
 'Advanced', 6, 20, 'Use: ORDER BY TreasureName DESC', NULL, NULL),

-- TIER 4: DISTINCT & GROUP BY (Level 4-5, 20-40 points)
('Quest_T311', 'Unique Regions',
 'How many different regions are in our database? Use DISTINCT.',
 'Advanced', 6, 25, 'Use: SELECT DISTINCT Region FROM Locations', NULL, NULL),

('Quest_T312', 'Unique Categories',
 'How many distinct treasure categories exist?',
 'Advanced', 6, 25, 'Use: SELECT DISTINCT Category FROM Treasures', NULL, NULL),

('Quest_T313', 'Unique Countries',
 'How many different countries are represented in our locations?',
 'Advanced', 6, 25, 'Use: SELECT DISTINCT Country FROM Locations', NULL, NULL),

('Quest_T314', 'Treasures per Category',
 'Group treasures by category and count how many in each category.',
 'Advanced', 6, 30, 'Use: GROUP BY Category, COUNT(*)', NULL, NULL),

('Quest_T315', 'Treasures per Location',
 'How many treasures are at each location?',
 'Advanced', 6, 30, 'Use: GROUP BY LocationID, COUNT(*)', NULL, NULL),

('Quest_T316', 'Categories with Most Treasures',
 'Which category has the most treasures? Use GROUP BY and ORDER BY.',
 'Advanced', 7, 35, 'Use: GROUP BY Category, ORDER BY COUNT(*) DESC, LIMIT 1', NULL, NULL),

('Quest_T317', 'Locations with 3+ Treasures',
 'Find locations with 3 or more treasures using HAVING clause.',
 'Advanced', 7, 35, 'Use: GROUP BY LocationID HAVING COUNT(*) >= 3', NULL, NULL),

('Quest_T318', 'Average Treasure Value by Category',
 'What is the average value of treasures in each category?',
 'Advanced', 7, 35, 'Use: GROUP BY Category, AVG(Value)', NULL, NULL),

('Quest_T319', 'Total Value per Category',
 'Calculate total value for each treasure category.',
 'Advanced', 7, 35, 'Use: GROUP BY Category, SUM(Value)', NULL, NULL),

('Quest_T320', 'Most Experienced Hunter per Location',
 'Find the most experienced hunter in each location.',
 'Advanced', 7, 40, 'Use: GROUP BY LocationID, MAX(Experience)', NULL, NULL),

('Quest_T321', 'Unique Specialties',
 'How many different hunter specialties exist?',
 'Advanced', 7, 25, 'Use: SELECT DISTINCT Specialty FROM Hunters', NULL, NULL),

('Quest_T322', 'Hunters per Specialty',
 'How many hunters have each specialty?',
 'Advanced', 7, 30, 'Use: GROUP BY Specialty, COUNT(*)', NULL, NULL),

('Quest_T323', 'Discovery Years Represented',
 'What years are represented in the YearDiscovered column?',
 'Advanced', 7, 30, 'Use: SELECT DISTINCT YearDiscovered, ORDER BY ASC', NULL, NULL),

('Quest_T324', 'Treasures per Year',
 'How many treasures were discovered in each year?',
 'Advanced', 7, 30, 'Use: GROUP BY YearDiscovered, COUNT(*)', NULL, NULL),

('Quest_T325', 'Hidden Treasure Count',
 'How many treasures are hidden vs discovered?',
 'Advanced', 7, 30, 'Use: GROUP BY Hidden, COUNT(*)', NULL, NULL),

-- TIER 5: JOINs MASTERY (Level 5-6, 25-50 points)
('Quest_T5_01', 'Treasures and Their Locations',
 'Join Treasures with Locations to show each treasure and its location name.',
 'Advanced', 5, 30, 'Use: INNER JOIN ON LocationID', NULL, NULL),

('Quest_T5_02', 'Treasures in Africa',
 'Find treasures located in Africa using a JOIN with WHERE clause.',
 'Advanced', 5, 35, 'Use: JOIN + WHERE Region = ''Africa''', NULL, NULL),

('Quest_T5_03', 'Hunters and Their Locations',
 'Show each hunter and the location they''re assigned to.',
 'Advanced', 5, 30, 'Use: JOIN Hunters with Locations', NULL, NULL),

('Quest_T5_04', 'Which Treasures Were Discovered by Whom',
 'Join Treasures, TreasureHunterAssociations, and Hunters to see who discovered what.',
 'Advanced', 6, 40, 'Use: 3-table JOIN', NULL, NULL),

('Quest_T5_05', 'Treasure with Hunter Names',
 'Show each treasure along with the name of the hunter who discovered it.',
 'Advanced', 6, 40, 'Use: JOIN through TreasureHunterAssociations', NULL, NULL),

('Quest_T5_06', 'Locations with Their Treasures Counted',
 'Join Locations with Treasures and show location name with treasure count.',
 'Advanced', 6, 40, 'Use: JOIN + GROUP BY + COUNT', NULL, NULL),

('Quest_T5_07', 'Hunters with Their Specialties Matched',
 'Show hunters with their location names and specialties.',
 'Advanced', 6, 35, 'Use: JOIN Hunters with Locations', NULL, NULL),

('Quest_T5_08', 'High-Value Treasures from Asia',
 'Find treasures worth > 500 in Asia using JOIN + WHERE.',
 'Advanced', 6, 40, 'Use: JOIN + WHERE Value > 500 AND Region = ''Asia''', NULL, NULL),

('Quest_T5_09', 'Recent Discoveries with Hunter Details',
 'Show treasures discovered after 2020 with hunter names who found them.',
 'Advanced', 6, 45, 'Use: Multiple JOINs with WHERE YearDiscovered >= 2020', NULL, NULL),

('Quest_T5_10', 'Treasure Count by Region',
 'Join Locations and Treasures, then group by region to count treasures per region.',
 'Advanced', 6, 40, 'Use: JOIN + GROUP BY', NULL, NULL),

('Quest_T5_11', 'Hunters Who Haven''t Found Treasures',
 'Find hunters with no treasure discoveries (use LEFT JOIN).',
 'Advanced', 6, 45, 'Use: LEFT JOIN TreasureHunterAssociations WHERE DiscoveryDate IS NULL', NULL, NULL),

('Quest_T5_12', 'All Treasure Records with Full Context',
 'Get treasure name, location name, hunter name, and discovery date.',
 'Advanced', 7, 50, 'Use: Complex multi-table JOIN', NULL, NULL),

('Quest_T5_13', 'Treasures with Multiple Hunters',
 'Show treasures that have been discovered by more than one hunter.',
 'Advanced', 7, 45, 'Use: JOIN + GROUP BY + HAVING COUNT > 1', NULL, NULL),

('Quest_T5_14', 'Most Active Locations',
 'Join to find locations with the most treasure discoveries.',
 'Advanced', 7, 45, 'Use: JOIN + GROUP BY + ORDER BY COUNT DESC', NULL, NULL),

('Quest_T5_15', 'Expert Specialists per Region',
 'Show the most experienced hunter for each region.',
 'Advanced', 7, 50, 'Use: JOIN + GROUP BY + MAX(Experience)', NULL, NULL),

('Quest_T5_16', 'Treasure Discovery Timeline',
 'Show treasures with discovery dates and hunter details in chronological order.',
 'Advanced', 7, 50, 'Use: JOIN + ORDER BY DiscoveryDate', NULL, NULL),

('Quest_T5_17', 'Empty Locations with Details',
 'Find locations that contain no treasures (using LEFT JOIN).',
 'Advanced', 7, 45, 'Use: LEFT JOIN WHERE TreasureID IS NULL', NULL, NULL),

('Quest_T5_18', 'Category Distribution by Region',
 'Show how many treasures of each category exist in each region.',
 'Advanced', 7, 50, 'Use: JOIN + GROUP BY multiple columns', NULL, NULL),

('Quest_T5_19', 'Hunter Success Rate',
 'Calculate number of discoveries per hunter and show their location.',
 'Advanced', 7, 50, 'Use: JOIN + COUNT + GROUP BY', NULL, NULL),

('Quest_T5_20', 'Cross-Regional Treasure Value Analysis',
 'Compare average treasure values across regions using JOIN + GROUP BY.',
 'Advanced', 7, 50, 'Use: JOIN + AVG + GROUP BY Region', NULL, NULL),

-- TIER 6: ADVANCED FUNCTIONS (Level 6-7, 30-60 points)
('Quest_T6_01', 'Total Treasure Value',
 'Calculate the total value of all treasures in the database.',
 'Expert', 6, 30, 'Use: SUM(Value)', NULL, NULL),

('Quest_T6_02', 'Average Treasure Value',
 'What is the average value of a treasure?',
 'Expert', 6, 30, 'Use: AVG(Value)', NULL, NULL),

('Quest_T6_03', 'Most and Least Valuable',
 'Show the maximum and minimum treasure values.',
 'Expert', 6, 35, 'Use: MAX(Value), MIN(Value)', NULL, NULL),

('Quest_T6_04', 'Treasure Name Length',
 'List treasures with the length of their names.',
 'Expert', 6, 30, 'Use: LEN(TreasureName)', NULL, NULL),

('Quest_T6_05', 'Uppercase Treasure Names',
 'Display all treasure names in uppercase.',
 'Expert', 6, 30, 'Use: UPPER(TreasureName)', NULL, NULL),

('Quest_T6_06', 'Lowercase Hunter Names',
 'Display all hunter names in lowercase.',
 'Expert', 6, 30, 'Use: LOWER(HunterName)', NULL, NULL),

('Quest_T6_07', 'First 5 Characters of Names',
 'Extract first 5 characters of treasure names.',
 'Expert', 6, 35, 'Use: SUBSTRING(TreasureName, 1, 5)', NULL, NULL),

('Quest_T6_08', 'String Concatenation: Treasure Profile',
 'Combine treasure name and category into one string.',
 'Expert', 7, 40, 'Use: CONCAT() or + operator', NULL, NULL),

('Quest_T6_09', 'Extract Year from Discovery',
 'Extract just the year from YearDiscovered column.',
 'Expert', 7, 35, 'Use: YEAR() function or DATEPART()', NULL, NULL),

('Quest_T6_10', 'Treasures by Year Range',
 'Show treasures discovered between 2015-2020 with calculated age.',
 'Expert', 7, 40, 'Use: WHERE + calculated age difference', NULL, NULL),

('Quest_T6_11', 'Total Value by Category with Percentage',
 'Show each category''s total value and percentage of total.',
 'Expert', 7, 50, 'Use: SUM + calculation', NULL, NULL),

('Quest_T6_12', 'Treasure Classification by Value',
 'Classify treasures as "Premium" (>500), "Standard" (100-500), "Economy" (<100).',
 'Expert', 7, 50, 'Use: CASE WHEN statement', NULL, NULL),

('Quest_T6_13', 'Hunter Ranking by Experience',
 'Rank hunters from most to least experienced.',
 'Expert', 7, 45, 'Use: ROW_NUMBER() OVER (ORDER BY Experience DESC)', NULL, NULL),

('Quest_T6_14', 'Average Hunter Experience per Region',
 'Calculate average experience for hunters in each region.',
 'Expert', 7, 45, 'Use: AVG() + GROUP BY', NULL, NULL),

('Quest_T6_15', 'Type Conversion: Text to Numbers',
 'Convert treasure values to a different format if needed.',
 'Expert', 7, 35, 'Use: CAST or CONVERT', NULL, NULL),

-- TIER 7: COMPLEX QUERIES (Level 7-8, 50-100 points)
('Quest_T7_01', 'Subquery: Treasures Above Average Value',
 'Find treasures worth more than the average treasure value.',
 'Expert', 7, 60, 'Use: Subquery in WHERE clause', NULL, NULL),

('Quest_T7_02', 'CTE: Category Analysis',
 'Use a Common Table Expression (CTE) to analyze treasures by category.',
 'Expert', 7, 65, 'Use: WITH ... AS (CTE)', NULL, NULL),

('Quest_T7_03', 'Subquery in FROM: Derived Table',
 'Use a subquery as a derived table to get aggregated treasure data.',
 'Expert', 8, 70, 'Use: Subquery in FROM clause', NULL, NULL),

('Quest_T7_04', 'UNION: Combining Datasets',
 'Combine results from two different queries using UNION.',
 'Expert', 8, 70, 'Use: UNION operator', NULL, NULL),

('Quest_T7_05', 'Complex CTE: Multi-Step Analysis',
 'Create multiple CTEs to perform complex treasure analysis.',
 'Expert', 8, 75, 'Use: Multiple WITH clauses', NULL, NULL),

('Quest_T7_06', 'Window Function: Running Total',
 'Use window function to calculate running total of treasure values.',
 'Expert', 8, 75, 'Use: SUM() OVER (ORDER BY)', NULL, NULL),

('Quest_T7_07', 'Ranking Treasures: RANK vs ROW_NUMBER',
 'Compare RANK and ROW_NUMBER functions for treasure rankings.',
 'Expert', 8, 70, 'Use: RANK() and ROW_NUMBER()', NULL, NULL),

('Quest_T7_08', 'Lead/Lag: Comparing Adjacent Values',
 'Use LAG to compare each treasure''s value to the previous one.',
 'Expert', 8, 75, 'Use: LAG() OVER (ORDER BY)', NULL, NULL),

('Quest_T7_09', 'Pivot Table: Category by Region',
 'Create a pivot-style analysis showing categories across regions.',
 'Expert', 8, 80, 'Use: CASE + GROUP BY or PIVOT', NULL, NULL),

('Quest_T7_10', 'Complex Aggregation: Multi-level Analysis',
 'Perform multi-dimensional aggregation on treasures.',
 'Expert', 8, 85, 'Use: Multiple GROUP BY levels', NULL, NULL),

('Quest_T7_11', 'INTERSECT: Common Elements',
 'Find common values between two result sets.',
 'Expert', 8, 70, 'Use: INTERSECT operator', NULL, NULL),

('Quest_T7_12', 'EXCEPT: Finding Differences',
 'Find values in one set but not in another.',
 'Expert', 8, 70, 'Use: EXCEPT operator', NULL, NULL),

('Quest_T7_13', 'Nested Subqueries: Deep Analysis',
 'Use nested subqueries for complex logical operations.',
 'Expert', 8, 85, 'Use: Multiple levels of subqueries', NULL, NULL),

('Quest_T7_14', 'CTE with Recursion: Hierarchical Data',
 'Use recursive CTE if applicable to your data structure.',
 'Expert', 8, 90, 'Use: Recursive CTE', NULL, NULL),

('Quest_T7_15', 'Performance Analysis: Query Optimization',
 'Write an efficient query to solve a complex problem.',
 'Expert', 9, 100, 'Use: Optimized query techniques', NULL, NULL),

-- TIER 8: REAL-WORLD ANALYSIS (Level 8-9, 75-200 points)
('Quest_T8_01', 'Regional Treasure Assessment',
 'Comprehensive analysis of treasures by region including value, count, and categories.',
 'Expert', 8, 80, 'Multi-table analysis with aggregation', NULL, NULL),

('Quest_T8_02', 'Hunter Effectiveness Ranking',
 'Determine which hunters have been most successful at finding valuable treasures.',
 'Expert', 8, 90, 'Complex JOIN + aggregation + ranking', NULL, NULL),

('Quest_T8_03', 'Treasure Value Trends Over Time',
 'Analyze how treasure values have changed across discovery years.',
 'Expert', 8, 85, 'Time-series analysis with aggregation', NULL, NULL),

('Quest_T8_04', 'Geographic Hotspots',
 'Identify the most productive treasure hunting regions and their characteristics.',
 'Expert', 9, 100, 'Multi-dimensional analysis', NULL, NULL),

('Quest_T8_05', 'Category Performance Dashboard',
 'Create a comprehensive dashboard-style analysis of all treasure categories.',
 'Expert', 9, 110, 'Complex multi-level aggregation', NULL, NULL),

('Quest_T8_06', 'Hunter Collaboration Network',
 'Find hunters who have worked together on treasure discoveries.',
 'Expert', 9, 120, 'Complex relationship analysis', NULL, NULL),

('Quest_T8_07', 'Hidden Treasure Assessment',
 'Analyze which hidden treasures might be most valuable and promising.',
 'Expert', 9, 100, 'Strategic analysis query', NULL, NULL),

('Quest_T8_08', 'Specialist Opportunity Analysis',
 'Find opportunities for hunters to expand their specialties based on regional needs.',
 'Expert', 9, 120, 'Strategic business logic query', NULL, NULL),

('Quest_T8_09', 'Cross-Regional Comparison Report',
 'Generate detailed comparison of treasure hunting success across all regions.',
 'Expert', 9, 130, 'Advanced reporting query', NULL, NULL),

('Quest_T8_10', 'Predictive Analysis: Where to Hunt Next',
 'Based on historical data, determine promising locations for future treasure hunts.',
 'Expert', 9, 150, 'Advanced analytical query', NULL, NULL);

-- Insert records for all 115 quests into schema.sql

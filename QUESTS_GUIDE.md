# 🎮 QUESTS GUIDE - T-SQL Learning Adventure

**Date**: November 5, 2025  
**System**: Treasure Hunt T-SQL Learning Platform  
**Total Quests**: 115 (Tiers 1-8, tier-based progression)  
**Estimated Learning Time**: 40+ hours total (entire system)

---

## 🎯 What Are Quests?

Instead of "clues," we call them **Quests**. Each quest is a hands-on SQL challenge that progressively builds your T-SQL skills. Complete quests to earn points and unlock treasures!

### Quest Progression System

```
TIER 1 (T1_01-T1_15) - SELECT Fundamentals
    ↓ (Learn basics)
TIER 2 (T2_01-T2_15) - WHERE & Filtering
    ↓ (Master filtering)
TIER 3-4 (T3/T4) - ORDER, GROUP BY, DISTINCT
    ↓ (Structure data)
TIER 5 (T5_01-T5_20) - JOINs Mastery
    ↓ (Connect tables)
TIER 6-8 (T6/T7/T8) - Advanced & Real-World
    ↓ (Become expert)
TREASURE HUNTER! 🏴‍☠️
```

**See QUEST_NAMING_CONVENTION.md for complete tier structure with all 115 quests.**

---

## 🌟 TIER 1 QUESTS (SELECT Fundamentals)

### Quest_T1_01: First Steps - Find All Treasures ⭐
**Tier**: 1 | **Points**: 10 | **Difficulty**: ⭐

**Description**:  
Your first quest! Write a simple SELECT statement to retrieve all treasures from the database.

**Learning Objective**:  
Understand basic SELECT syntax and how to retrieve all columns from a table.

**Hint**:  
Use: `SELECT * FROM Treasures`

**Example Solution**:
```sql
SELECT * FROM Treasures;
```

**What You'll Learn**:
- SELECT statement syntax
- Table names and structure
- Asterisk (*) for all columns

---

### Quest_T1_02: Treasure Worth More - Filter by Value 💰
**Tier**: 1 | **Points**: 15 | **Difficulty**: ⭐⭐

**Description**:  
Not all treasures are equally valuable. Find all treasures with a value greater than 500 thousand. How many did you find?

**Learning Objective**:  
Use WHERE clause to filter records based on numeric comparisons.

**Hint**:  
Use: `SELECT * FROM Treasures WHERE Value > 500`

**Example Solution**:
```sql
SELECT TreasureName, Value, Category 
FROM Treasures 
WHERE Value > 500
ORDER BY Value DESC;
```

**What You'll Learn**:
- WHERE clause for filtering
- Comparison operators (>, <, =, etc.)
- Numeric filtering logic
- ORDER BY for sorting

---

### Quest_T1_03: Hidden Treasures - Count the Undiscovered 👀
**Tier**: 1 | **Points**: 15 | **Difficulty**: ⭐⭐

**Description**:  
Many treasures remain hidden and await discovery. Count how many treasures are still hidden (Hidden = 1) in the database. This is your first aggregate function!

**Learning Objective**:  
Understand aggregate functions, specifically COUNT(), and filter with boolean values.

**Hint**:  
Use: `SELECT COUNT(*) FROM Treasures WHERE Hidden = 1`

**Example Solution**:
```sql
SELECT COUNT(*) as HiddenTreasureCount
FROM Treasures 
WHERE Hidden = 1;
```

**What You'll Learn**:
- Aggregate functions (COUNT)
- Boolean filtering (0 and 1 values)
- Aliasing columns (AS)
- Single result queries

---

## 🏆 TIER 2 QUESTS (WHERE & Filtering)

### Quest_T2_01: Expert Hunters - Find Specialists 👨‍🏫
**Tier**: 2 | **Points**: 25 | **Difficulty**: ⭐⭐⭐

**Description**:  
To find treasures, we need expert hunters. Find all hunters who specialize in "Gems and Jewels" and show their experience years.

**Learning Objective**:  
Use LIKE operator for text pattern matching and filter by specific columns.

**Hint**:  
Use: `SELECT * FROM Hunters WHERE Specialty LIKE '%Gems%'`

**Example Solution**:
```sql
SELECT HunterName, Specialty, Experience 
FROM Hunters 
WHERE Specialty LIKE '%Gems and Jewels%'
ORDER BY Experience DESC;
```

**What You'll Learn**:
- LIKE operator for pattern matching
- Wildcard characters (%)
- Text filtering techniques
- Multiple WHERE conditions

---

### Quest_T2_02: Locations with Multiple Treasures 🗺️
**Tier**: 2 | **Points**: 30 | **Difficulty**: ⭐⭐⭐

**Description**:  
Some locations are treasure hotspots! Find all locations that contain 3 or more treasures. Group treasures by location and count them. Use HAVING clause!

**Learning Objective**:  
Master GROUP BY for grouping records and HAVING for filtering groups based on aggregate functions.

**Hint**:  
Use: `GROUP BY LocationID` and `HAVING COUNT(*) >= 3`

**Example Solution**:
```sql
SELECT 
    l.LocationName, 
    COUNT(t.TreasureID) as TreasureCount
FROM Locations l
LEFT JOIN Treasures t ON l.LocationID = t.LocationID
GROUP BY l.LocationID, l.LocationName
HAVING COUNT(t.TreasureID) >= 3
ORDER BY TreasureCount DESC;
```

**What You'll Learn**:
- GROUP BY clause
- HAVING clause (filtering groups)
- COUNT aggregate function
- LEFT JOIN basics
- Multi-column grouping

---

### Quest_T2_03: Treasure and Location Connection 🔗
**Tier**: 2 | **Points**: 30 | **Difficulty**: ⭐⭐⭐

**Description**:  
Find all treasures and the location names where they are hidden. This requires your first JOIN between two tables!

**Learning Objective**:  
Understand and execute INNER JOIN to combine data from two related tables.

**Hint**:  
Use: `JOIN Treasures with Locations ON LocationID`

**Example Solution**:
```sql
SELECT 
    t.TreasureName,
    t.Value,
    l.LocationName,
    l.Country,
    t.Category
FROM Treasures t
INNER JOIN Locations l ON t.LocationID = l.LocationID
ORDER BY t.Value DESC;
```

**What You'll Learn**:
- INNER JOIN syntax
- Table aliasing (AS)
- Primary/Foreign key relationships
- Qualified column names (table.column)
- Multi-table queries

---

### Quest_T2_04: Hunter-Treasure Relationships 🔍
**Tier**: 2 | **Points**: 40 | **Difficulty**: ⭐⭐⭐⭐

**Description**:  
Discover which hunters found which treasures. Show hunter names, treasure names, and their roles (Discoverer, Assistant, etc.). This is a complex multi-table JOIN!

**Learning Objective**:  
Execute a complex query involving three tables connected through foreign keys.

**Hint**:  
Use: 3 JOINs connecting Hunters → TreasureHunterAssociations → Treasures

**Example Solution**:
```sql
SELECT 
    h.HunterName,
    t.TreasureName,
    a.Role,
    a.DiscoveryDate
FROM Hunters h
INNER JOIN TreasureHunterAssociations a ON h.HunterID = a.HunterID
INNER JOIN Treasures t ON a.TreasureID = t.TreasureID
WHERE a.DiscoveryDate IS NOT NULL
ORDER BY a.DiscoveryDate DESC;
```

**What You'll Learn**:
- Multiple INNER JOINs
- Junction/association tables
- NULL checking (IS NOT NULL)
- Complex data relationships
- Real-world data modeling

---

## 🏅 TIER 5+ QUESTS (Advanced & Master Levels)

### Quest_T5_01: Most Prolific Hunters 🥇
**Tier**: 5 | **Points**: 50 | **Difficulty**: ⭐⭐⭐⭐⭐

**Description**:  
Who are the most successful hunters? Find the hunter who has discovered the most treasures. Show their name and how many treasures they've discovered.

**Learning Objective**:  
Combine GROUP BY, aggregate functions, ORDER BY, and TOP to find maximum values.

**Hint**:  
Use: `GROUP BY with COUNT, ORDER BY DESC, TOP 1`

**Example Solution**:
```sql
SELECT TOP 1
    h.HunterName,
    COUNT(a.TreasureID) as TreasuresDiscovered
FROM Hunters h
INNER JOIN TreasureHunterAssociations a ON h.HunterID = a.HunterID
GROUP BY h.HunterID, h.HunterName
ORDER BY COUNT(a.TreasureID) DESC;
```

**What You'll Learn**:
- TOP clause for limiting results
- GROUP BY with aggregation
- Ranking/sorting data
- Finding maximum/minimum groups
- Performance considerations

---

### Quest_T5_02: Top Treasures by Value and Discoverers 👑
**Tier**: 5 | **Points**: 60 | **Difficulty**: ⭐⭐⭐⭐⭐

**Description**:  
List the top 5 most valuable treasures and all hunters who discovered them. Format the hunter names together. This combines ordering, limiting, and string aggregation!

**Learning Objective**:  
Use advanced string aggregation (STRING_AGG) to concatenate multiple rows into a single value.

**Hint**:  
Use: `ORDER BY Value DESC`, `LIMIT 5 / TOP 5`, and `STRING_AGG` function

**Example Solution**:
```sql
SELECT TOP 5
    t.TreasureID,
    t.TreasureName,
    t.Value,
    t.Category,
    STRING_AGG(h.HunterName, ', ') as Discoverers
FROM Treasures t
LEFT JOIN TreasureHunterAssociations a ON t.TreasureID = a.TreasureID
LEFT JOIN Hunters h ON a.HunterID = h.HunterID
GROUP BY t.TreasureID, t.TreasureName, t.Value, t.Category
ORDER BY t.Value DESC;
```

**What You'll Learn**:
- STRING_AGG for string concatenation
- GROUP_CONCAT patterns
- Complex aggregation scenarios
- LEFT JOINs (showing all treasures even without hunters)
- Real-world reporting techniques

---

### Quest_T5_03: Complex Analysis - Treasure Categories 📊
**Tier**: 5 | **Points**: 75 | **Difficulty**: ⭐⭐⭐⭐⭐

**Description**:  
Analyze treasure value patterns by category. For each category, show: category name, average value, count of treasures, and max value. Then find which category has the highest average!

**Learning Objective**:  
Execute complex aggregation queries with multiple aggregate functions and use CTEs (Common Table Expressions) or subqueries for analysis.

**Hint**:  
Use: `GROUP BY Category`, multiple aggregates, subquery or CTE for final analysis

**Example Solution (Using CTE)**:
```sql
WITH CategoryAnalysis AS (
    SELECT 
        Category,
        COUNT(*) as TreasureCount,
        AVG(CAST(Value AS FLOAT)) as AverageValue,
        MAX(Value) as MaxValue,
        MIN(Value) as MinValue
    FROM Treasures
    WHERE Category IS NOT NULL
    GROUP BY Category
)
SELECT TOP 1
    Category,
    TreasureCount,
    ROUND(AverageValue, 2) as AvgValue,
    MaxValue,
    MinValue
FROM CategoryAnalysis
ORDER BY AverageValue DESC;
```

**Alternative Solution (Using Subquery)**:
```sql
SELECT TOP 1
    Category,
    COUNT(*) as TreasureCount,
    AVG(CAST(Value AS FLOAT)) as AverageValue,
    MAX(Value) as MaxValue
FROM Treasures
WHERE Category IS NOT NULL
GROUP BY Category
ORDER BY AVG(CAST(Value AS FLOAT)) DESC;
```

**What You'll Learn**:
- Common Table Expressions (CTEs) / WITH clause
- Multiple aggregate functions in one query
- CAST for type conversion
- ROUND for numeric precision
- Subqueries for complex analysis
- Real-world business intelligence queries

---

## 🎯 Quest Progression Path

### Recommended Learning Order (Sample 10-Quest Path)

**Day 1 - Foundation** (2 hours)
- Complete Quest_T1_01 (SELECT basics)
- Complete Quest_T1_02 (WHERE filtering)
- Complete Quest_T1_03 (COUNT aggregation)

**Day 2 - Intermediate I** (2.5 hours)
- Complete Quest_T2_01 (Text filtering with LIKE)
- Complete Quest_T2_02 (GROUP BY and HAVING)
- Complete Quest_T2_03 (Basic JOIN)

**Day 3 - Intermediate II** (2 hours)
- Complete Quest_T2_04 (Complex multi-table JOIN)
- Review relationships between tables

**Day 4 - Advanced** (2.5 hours)
- Complete Quest_T5_01 (Aggregation with ranking)
- Complete Quest_T5_02 (String aggregation)
- Complete Quest_T5_03 (Complex analysis)

**Day 5 - Practice & Review** (1.5 hours)
- Re-do quests for fluency
- Experiment with variations
- Create your own queries

---

## 💡 Tips for Success

### Before Each Quest
1. Read the description carefully
2. Understand the learning objective
3. Look at the hint if you're stuck
4. Try to write the solution yourself first

### While Solving
1. Start with SELECT *
2. Add WHERE clauses incrementally
3. Test each JOIN separately
4. Verify your results make sense

### After Completing
1. Review your query for efficiency
2. Try alternative approaches
3. Explain it to a peer
4. Save successful queries for reference

---

## 🏆 Quest Completion Tracking

Your progress is tracked in the database:

```sql
-- See your quest completions
SELECT 
    q.QuestTitle,
    q.Difficulty,
    q.Points,
    qd.CompletedDate
FROM Quests q
INNER JOIN QuestDiscoveries qd ON q.QuestID = qd.QuestID
WHERE qd.StudentID = 'your_student_id'
ORDER BY qd.CompletedDate DESC;
```

---

## 📚 Resources

- **Refer to**: GETTING_STARTED.md for setup
- **Reference**: EXPANDED_DATA_GUIDE.md for database structure
- **Learn**: 02_query_practice.ipynb for hands-on exercises
- **Schema**: config/schema.sql for table relationships

---

## ✅ Quest Mastery Checklist

After completing all quests, you should be able to:

✅ Write basic SELECT statements  
✅ Filter data with WHERE clauses  
✅ Use aggregate functions (COUNT, AVG, MAX, MIN, SUM)  
✅ Group and filter groups (GROUP BY, HAVING)  
✅ Join tables using INNER JOIN  
✅ Join multiple tables in one query  
✅ Sort and limit results  
✅ Use string aggregation  
✅ Write complex multi-step queries  
✅ Analyze data for insights  

---

## 🎮 Start Your Adventure!

You are ready to embark on this T-SQL treasure hunt. Each quest completed brings you closer to mastering SQL!

**Ready to begin?**

```sql
-- Find all available quests (see QUEST_NAMING_CONVENTION.md for all 115 quests)
SELECT QuestCode, QuestTitle, Difficulty, Points, Tier
FROM Quests
ORDER BY Tier ASC, QuestCode ASC;

-- Start with Tier 1 quests (Quest_T1_01 through Quest_T1_15)!
```

🏴‍☠️ **Good luck, adventurer! May your queries return the treasures you seek!** 💎

---

## 📚 Additional Resources

- **Full Quest List**: See `QUEST_NAMING_CONVENTION.md` for all 115 quests organized by tier
- **Quest Database Records**: Check `config/schema.sql` for complete quest definitions
- **Historical Development**: See `QUEST_EXPANSION_COMPLETE.md` for system design details
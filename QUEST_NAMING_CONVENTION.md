# Quest Naming Convention: Tier-Based System

**Date**: November 5, 2025  
**Status**: ✅ IMPLEMENTED  
**Impact**: All 115 quests renamed with new tier-based convention

---

## Overview

The 115-quest system now uses a **tier-based naming convention** that clearly indicates difficulty progression and tier placement. This replaces the previous letter-based system (B, I, M, A, E, X, W) with a more intuitive format.

---

## New Naming Format

### Pattern: `Quest_T{Tier}_{QuestNumber}`

- **T** = Tier (1-8)
- **Tier Number** = Which tier the quest belongs to
- **Quest Number** = Sequential number within that tier (01-25)

### Examples
- `Quest_T1_01` = Tier 1, Quest 01 (SELECT Fundamentals, Beginner)
- `Quest_T5_12` = Tier 5, Quest 12 (JOINs Mastery, mid-tier)
- `Quest_T8_10` = Tier 8, Quest 10 (Real-World Analysis, Expert)

---

## Complete 8-Tier Breakdown

| Tier | Skill Focus | Level | Quest Codes | Count | Points |
|------|-------------|-------|-------------|-------|--------|
| **1** | SELECT Fundamentals | 1-2 | `Quest_T1_01` to `Quest_T1_15` | 15 | 5-25 |
| **2** | WHERE & Filtering | 2-3 | `Quest_T2_01` to `Quest_T2_15` | 15 | 10-30 |
| **3** | ORDER & LIMIT | 3 | `Quest_T3_01` to `Quest_T3_10` | 10 | 15-35 |
| **4** | DISTINCT & GROUP BY | 4-5 | `Quest_T4_01` to `Quest_T4_15` | 15 | 20-40 |
| **5** | JOINs Mastery | 5-6 | `Quest_T5_01` to `Quest_T5_20` | 20 | 25-50 |
| **6** | Advanced Functions | 6-7 | `Quest_T6_01` to `Quest_T6_15` | 15 | 30-60 |
| **7** | Complex Queries | 7-8 | `Quest_T7_01` to `Quest_T7_15` | 15 | 50-100 |
| **8** | Real-World Analysis | 8-9 | `Quest_T8_01` to `Quest_T8_10` | 10 | 75-200 |
| | | | **TOTAL** | **115** | **5,500+** |

---

## Previous Naming Convention (Deprecated)

⚠️ **DEPRECATED (November 5, 2025)** - Use tier-based naming instead

Old system used single-letter prefixes (no longer in use):

- ~~`Quest_B01` through `Quest_B15`~~ → Beginner (NOW: `Quest_T1_01` - `Quest_T1_15`)
- ~~`Quest_I01` through `Quest_I15`~~ → Intermediate (NOW: `Quest_T2_01` - `Quest_T2_15`)
- ~~`Quest_M01` through `Quest_M25`~~ → Middle (NOW: Tiers 3-4 with `Quest_T3_01`-`Quest_T3_10` and `Quest_T4_01`-`Quest_T4_15`)
- ~~`Quest_A01` through `Quest_A20`~~ → Advanced (NOW: `Quest_T5_01` - `Quest_T5_20`)
- ~~`Quest_E01` through `Quest_E15`~~ → Expert (NOW: `Quest_T6_01` - `Quest_T6_15`)
- ~~`Quest_X01` through `Quest_X15`~~ → eXtreme (NOW: `Quest_T7_01` - `Quest_T7_15`)
- ~~`Quest_W01` through `Quest_W10`~~ → World (NOW: `Quest_T8_01` - `Quest_T8_10`)

**Why this changed**: The old system didn't clearly indicate tier progression or levels. Letters like "M" for Middle and "W" for World were ambiguous.

---

## Benefits of Tier-Based Naming

✅ **Clear Progression**: T1 < T2 < ... < T8 is immediately obvious  
✅ **Self-Documenting**: Quest code reveals tier at a glance  
✅ **Easy Parsing**: Simple regex patterns for filtering by tier  
✅ **Scalable**: Easy to add Tier 9-12 if needed later  
✅ **Student-Friendly**: Clearly shows "I'm on Tier 3" for motivation  
✅ **API-Friendly**: Tier filtering becomes straightforward  

---

## Implementation Details

### Files Updated

1. **config/schema.sql**
   - ✅ All 115 INSERT statements in Quests table
   - ✅ Comment examples updated

2. **QUEST_EXPANSION_COMPLETE.md**
   - ✅ All tier descriptions
   - ✅ Quest code reference section

3. **EXPANDED_DATA_GUIDE.md**
   - ✅ Quest examples section
   - ✅ Quest discovery documentation

4. **QUESTS_115_INSERT.sql**
   - ✅ Complete SQL reference file with all 115 quests

---

## Conversion Mapping

| Old Format | New Format | Tier | Count |
|-----------|-----------|------|-------|
| B01-B15 | T1_01-T1_15 | 1 | 15 |
| I01-I15 | T2_01-T2_15 | 2 | 15 |
| M01-M10 | T3_01-T3_10 | 3 | 10 |
| M11-M25 | T4_01-T4_15 | 4 | 15 |
| A01-A20 | T5_01-T5_20 | 5 | 20 |
| E01-E15 | T6_01-T6_15 | 6 | 15 |
| X01-X15 | T7_01-T7_15 | 7 | 15 |
| W01-W10 | T8_01-T8_10 | 8 | 10 |

---

## Next Steps

### Phase 5: Python API Updates (Not Started)
- [ ] Update quest filtering endpoints to use tier parameter
- [ ] Add tier-based quest retrieval functions
- [ ] Update test fixtures to use new quest codes

### Phase 6: Testing (Not Started)
- [ ] Verify all test fixtures use new naming
- [ ] Run full test suite
- [ ] Update student-facing UI references

---

## Database Query Examples

### Query by Tier
```sql
-- Get all Tier 3 quests
SELECT * FROM Quests WHERE QuestCode LIKE 'Quest_T3_%'

-- Get first 5 Tier 1 quests
SELECT TOP 5 * FROM Quests WHERE QuestCode LIKE 'Quest_T1_%'
ORDER BY QuestCode
```

### Query by Difficulty Range
```sql
-- Get all beginner to intermediate quests (Tiers 1-2)
SELECT * FROM Quests 
WHERE QuestCode LIKE 'Quest_T1_%' 
   OR QuestCode LIKE 'Quest_T2_%'
ORDER BY Level, QuestCode

-- Get only expert tier quests (Tiers 7-8)
SELECT * FROM Quests 
WHERE QuestCode LIKE 'Quest_T7_%' 
   OR QuestCode LIKE 'Quest_T8_%'
ORDER BY Points DESC
```

### Count Quests by Tier
```sql
SELECT 
    SUBSTRING(QuestCode, 9, 1) AS Tier,
    COUNT(*) AS QuestCount,
    SUM(Points) AS TotalPoints
FROM Quests
GROUP BY SUBSTRING(QuestCode, 9, 1)
ORDER BY Tier
```

---

## Student Communication

### How to Explain to Students

> "Quest codes now follow a simple tier system. Every quest starts with `Quest_T` followed by a number 1-8 (the tier) and then a quest number. For example:
> - **Quest_T1_05** means you're on Tier 1 (SELECT Fundamentals), quest 5
> - **Quest_T8_10** is the final Tier 8 (Real-World Analysis) quest
> 
> The higher the tier number, the more advanced the SQL concepts. See how far you can go!"

---

## Version History

| Version | Date | Change |
|---------|------|--------|
| 1.0 | Nov 5, 2025 | Initial tier-based naming system implemented |

---

## FAQ

**Q: Why change from the letter system?**  
A: The letter system was ambiguous and didn't clearly indicate progression. T1 → T8 is instantly clear.

**Q: Can students still solve the same quests?**  
A: Yes! Only the quest codes changed. The learning content, difficulty, and point values remain identical.

**Q: What about old quest references in documentation?**  
A: All documentation has been updated. Old letter codes should not appear in active documentation.

**Q: Will this affect the database?**  
A: No, this is a naming convention change only. All data relationships remain the same.

**Q: Can I revert to the old naming?**  
A: Yes, a simple find-and-replace in the database could revert the codes if needed, but the tier-based system is recommended going forward.

---

## Support

For questions about quest codes or tier placement, refer to:
- **Student Learning Path**: See QUEST_EXPANSION_COMPLETE.md
- **Full Quest Details**: See QUESTS_115_INSERT.sql
- **Data Structures**: See config/schema.sql


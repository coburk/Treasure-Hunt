# Instructor's Quick Reference

## Project Overview
**Treasure Hunt** is an interactive T-SQL learning platform where students discover treasures by writing increasingly complex SQL queries.

---

## 🚀 Quick Start (5 Minutes)

### 1. Database Setup
```bash
# In MSSQL Management Studio or Azure Data Studio:
# Open and execute: config/schema.sql
```

### 2. Environment Configuration
```bash
# Copy template
copy .env.example .env

# Edit .env with your database details
# DATABASE_URL=mssql+pyodbc://user:password@server/database?driver=ODBC+Driver+17+for+SQL+Server
```

### 3. Install Dependencies
```bash
pip install -r requirements.txt
```

### 4. Launch Platform
```bash
# Option A: Jupyter for learning
jupyter lab notebooks/

# Option B: Web API for gamification
uvicorn src.api.main:app --reload

# Option C: Both (separate terminals)
```

---

## 📖 Teaching Materials

### Notebook 1: Database Schema (`notebooks/01_database_schema.ipynb`)
- **Duration**: 15-20 minutes
- **Topics**: Tables, relationships, ERD, basic queries
- **Outcomes**: Students understand data structure
- **Activities**: Read schema, try example queries

### Notebook 2: Query Practice (`notebooks/02_query_practice.ipynb`)
- **Duration**: 45-60 minutes per section
- **Sections**:
  - Beginner (15 min): SELECT, WHERE, COUNT
  - Intermediate (20 min): JOINs, GROUP BY
  - Advanced (25 min): Subqueries, CASE, complex analysis
- **Activities**: Write and test queries

---

## 🎮 How Students Use the Platform

### Via Jupyter (Recommended for Learning)
```
1. Open notebook 01 → understand schema
2. Open notebook 02 → practice each exercise level
3. Write and execute queries directly
4. See results immediately
5. Advance to harder exercises
```

### Via Web API (For Gamification)
```
1. GET /api/clues → view available clues
2. GET /api/treasures → explore data
3. POST /api/query → run T-SQL query
4. POST /api/clues/{id}/submit → validate answer
5. GET /api/progress/{student_id} → view score
```

### API Endpoints at a Glance
```
GET  /                              # Health check
GET  /docs                          # API documentation
GET  /api/clues                     # List all clues
GET  /api/clues/{clue_id}          # Get specific clue
POST /api/clues/{clue_id}/submit   # Submit clue answer
POST /api/query                     # Execute query
POST /api/treasures/discover       # Find treasure-hunter link
GET  /api/progress/{student_id}    # View progress
GET  /api/hunters                   # List hunters
GET  /api/treasures                # List treasures
```

---

## 🧩 Sample Data in Database

### Hunters
- Captain Jack (15 years, Gold & Treasure)
- Dr. Sarah Chen (20 years, Ancient Artifacts)
- Marco Rossi (8 years, Gems & Jewels)
- Elena Vasquez (12 years, Underground)
- Kenji Yamamoto (10 years, Island)

### Treasures
- Golden Idol ($500k) - Hidden
- Pirate Gold Chest ($1000k) - Hidden
- Ruby of Amazon ($800k) - Hidden
- Diamond Crown ($1200k) - Hidden
- Pearl Collection ($350k) - Hidden
- Jade Statue ($400k) - DISCOVERED (2020)

### Sample Clue Answers
- **Clue_001**: `SELECT * FROM Treasures WHERE Value > 400` → Returns 5 treasures
- **Clue_002**: `SELECT * FROM Hunters WHERE Specialty LIKE '%Gems%'` → Marco Rossi
- **Clue_003**: `SELECT COUNT(*) FROM Treasures WHERE Hidden = 1` → 5

---

## 📊 Clue Difficulty Progression

| Level | Clues | Topics | Student Skills |
|-------|-------|--------|-----------------|
| **Beginner (1-2)** | 1-3 | SELECT, WHERE, COUNT | Basic queries, filtering |
| **Intermediate (3-4)** | 4-7 | JOINs, GROUP BY, aggregation | Multi-table queries |
| **Advanced (5-6)** | 8-10 | Subqueries, CASE, complex logic | Expert-level problem solving |

---

## 💡 Teaching Tips

### For Beginners
1. Start with schema notebook - don't skip the ERD
2. Have them write SELECT * first to see all data
3. Introduce WHERE with simple conditions (Value > 500)
4. Progress to COUNT and filtering together

### For Intermediate Students
1. Explain JOINs with visual mapping (which columns connect)
2. Start with INNER JOIN (hunters have treasures)
3. Then add LEFT JOIN (some treasures have no hunters)
4. GROUP BY with COUNT is usually "aha moment"

### For Advanced Students
1. Challenge them to solve harder clues first
2. Ask them to optimize queries (fewer rows scanned)
3. Have them write queries without hints
4. Create new clues tailored to their interests

### Troubleshooting Common Issues
```
Issue: "Can't connect to database"
→ Check .env file, verify MSSQL is running, test with sqlcmd

Issue: "Syntax error in query"
→ Check MSSQL T-SQL syntax, not all SQL is the same

Issue: "Query returns no results"
→ Check table names, column names, filter conditions

Issue: "JOIN not working"
→ Verify foreign key relationships, use table aliases

Issue: "Still can't figure it out?"
→ Look at hint in ClueText, check sample queries in notebook 01
```

---

## 🎯 Learning Milestones

Students should achieve:
- **After Notebook 01**: Understand table relationships, can read schema diagrams
- **After Clue 1-3**: Can write SELECT, WHERE, COUNT queries
- **After Clue 4-6**: Can JOIN tables and use GROUP BY
- **After Clue 7-10**: Can solve complex multi-table problems

---

## 📈 Assessment Ideas

### For Grading
```
Points from Clues:
- Beginner clues (10-15 pts each): 30-45 points possible
- Intermediate clues (20-40 pts each): 70-100 points possible  
- Advanced clues (40-100 pts each): 140-200 points possible
- Total: 240-345 points possible

Grading Rubric:
- Full Points: Correct query, efficient, well-commented
- 75%: Correct but inefficient
- 50%: Correct answer but poor method
- 25%: Attempt shown, some understanding
- 0%: No submission or incorrect answer
```

### Extension Challenges
- "Write the query in fewer characters"
- "Write without subqueries"
- "Write using CTEs (Common Table Expressions)"
- "Create a stored procedure for this query"
- "Teach this query to a classmate"

---

## 🔧 Customization Guide

### Add More Clues
1. Edit `config/schema.sql` - add to Clues INSERT
2. Update `src/models/agent.py` - add validation method
3. Students see new clues automatically

### Add Sample Data
1. Edit `config/schema.sql` - add to INSERT statements
2. Re-run schema on test database
3. Test thoroughly before deploying

### Change Difficulty Levels
1. Edit `config/app_config.yaml` - modify difficulty_levels section
2. Restart API if running

### Customize Hints
1. Edit `config/schema.sql` - modify HintIfNeeded column
2. Hints show in API and notebooks

---

## 📚 File Reference for Instructors

| File | Purpose | When to Modify |
|------|---------|----------------|
| `config/schema.sql` | Database structure & sample data | Add treasures, hunters, clues |
| `src/models/agent.py` | Clue validation logic | Change validation rules |
| `src/api/main.py` | API endpoints | Add new endpoints/features |
| `src/data_processing/database.py` | Database queries | Performance optimization |
| `config/app_config.yaml` | Settings & difficulty | Adjust points, difficulty |
| `notebooks/01_*.ipynb` | Schema teaching | Update with new tables |
| `notebooks/02_*.ipynb` | Query practice | Add new exercises |

---

## 🆘 Common Support Questions

**Q: How do I add a new treasure?**
A: Edit `config/schema.sql`, add INSERT into Treasures table, re-run script

**Q: Can students modify the database?**
A: Currently no - they only execute SELECT queries. To allow INSERT/UPDATE, modify API permissions and create safe stored procedures

**Q: How do I see what queries students are running?**
A: Check the database logs, or add logging to `src/api/main.py` execute_query function

**Q: How do I reset a student's progress?**
A: DELETE from ClueDiscoveries WHERE StudentID = 'student_name'

**Q: Can I use this with a cloud database?**
A: Yes! Use Azure SQL Database connection string in .env

**Q: What if a query times out?**
A: Add query timeout to database.py, or rewrite inefficient queries

---

## 📞 Support & Resources

- **Setup Issues**: See `GETTING_STARTED.md`
- **Architecture**: See `.github/copilot-instructions.md`
- **API Details**: Visit `/docs` endpoint when running
- **Database Docs**: `config/schema.sql` comments
- **Query Help**: See `notebooks/01_database_schema.ipynb`

---

## ✅ Pre-Class Checklist

- [ ] Database created and schema loaded
- [ ] `.env` file configured with database connection
- [ ] Test API: `uvicorn src.api.main:app --reload` works
- [ ] Test Jupyter: Can open and run `notebooks/01_database_schema.ipynb`
- [ ] Sample data visible: Can see 5 hunters and 6 treasures
- [ ] All dependencies installed: `pip install -r requirements.txt`
- [ ] Clues visible via API: GET `/api/clues` returns 10 clues
- [ ] Test clue submission: Try submitting Clue_001 answer

**Ready? Launch the treasure hunt!** 🏴‍☠️

---

*For detailed information, see README.md, GETTING_STARTED.md, and SETUP_COMPLETE.md*

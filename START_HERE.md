# 🚀 START HERE - Quick Setup (5 Minutes)

## What You Just Got

A complete **T-SQL learning platform** where students discover treasures by writing database queries.

---

## 🎯 3-Step Quick Start

### Step 1: Database (2 minutes)

**Windows (SQL Server Management Studio or Azure Data Studio):**
1. Open `config/schema.sql` 
2. Create a new database called `treasure_hunt`
3. Execute the entire SQL script
4. ✓ Database ready!

**Alternative (Command Line):**
```bash
sqlcmd -S your_server -U username -P password -d treasure_hunt -i config/schema.sql
```

---

### Step 2: Configuration (2 minutes)

**Windows PowerShell:**
```bash
# Copy template
copy .env.example .env

# Edit .env with your database details
# Open .env in any text editor and find:
DATABASE_URL=mssql+pyodbc://username:password@server/treasure_hunt?driver=ODBC+Driver+17+for+SQL+Server
```

**Or set environment variables:**
```bash
$env:MSSQL_SERVER = "your_server"
$env:MSSQL_DATABASE = "treasure_hunt"
$env:MSSQL_USERNAME = "your_username"
$env:MSSQL_PASSWORD = "your_password"
```

---

### Step 3: Launch (1 minute)

**Choose your path:**

**Option A: Jupyter Lab (Learning Mode)**
```bash
jupyter lab notebooks/
```
Opens: `http://localhost:8888`
→ Start with `01_database_schema.ipynb`

**Option B: Web API (Gamification Mode)**
```bash
uvicorn src.api.main:app --reload
```
Opens: `http://localhost:8000/docs`
→ See all clues and submit answers

**Option C: Both (Full Experience)**
```bash
# In Terminal 1:
jupyter lab notebooks/

# In Terminal 2:
uvicorn src.api.main:app --reload
```

---

## ✅ Success Checklist

- [ ] Database `treasure_hunt` created
- [ ] `config/schema.sql` executed
- [ ] `.env` file configured
- [ ] Can see 5 hunters in database
- [ ] Can see 6 treasures in database
- [ ] Can see 10 clues in database
- [ ] Jupyter opens without errors
- [ ] API opens at localhost:8000/docs

---

## 📚 Documentation Map

```
START HERE (This File)
    ↓
GETTING_STARTED.md ← For students: detailed setup
    ↓
INSTRUCTOR_GUIDE.md ← For you: teaching tips
    ↓
LAUNCH_SUMMARY.md ← Visual project overview
    ↓
PROJECT_MANIFEST.md ← Complete technical inventory
```

---

## 🆘 If Something Doesn't Work

### Database Connection Failed
```bash
# 1. Check MSSQL is running
# 2. Verify connection string in .env
# 3. Test manually in SSMS/Azure Data Studio
# 4. Make sure ODBC Driver 17 is installed:
pip install pyodbc
```

### Can't Open Jupyter
```bash
pip install jupyter jupyterlab
jupyter lab notebooks/
```

### API Won't Start
```bash
pip install fastapi uvicorn
uvicorn src.api.main:app --reload
```

### See Full Details
→ Read `GETTING_STARTED.md` troubleshooting section

---

## 🎓 Ready to Teach?

Share this with students:
```bash
📎 GETTING_STARTED.md
```

It has everything they need:
- Step-by-step setup
- How to use Jupyter
- How to use the API
- Learning path
- Troubleshooting

---

## 💡 What Students See

### In Jupyter:
```python
# Students can write and run queries immediately
import pyodbc
cursor.execute("SELECT * FROM Hunters")
# Results show instantly!
```

### In API:
```
Clue_001: Find treasures worth > 400k
Submit Query: SELECT * FROM Treasures WHERE Value > 400
Response: ✓ Correct! +10 points
```

---

## 🎯 Project Inside

```
✅ Database:    6 tables, 20+ sample records
✅ API:          10 endpoints, interactive docs
✅ Clues:        10 progressive difficulty levels
✅ Exercises:    9 T-SQL practice problems
✅ Notebooks:    2 comprehensive tutorials
✅ Docs:         6 complete guides
```

---

## ⏱️ Timeline

```
Now: Everything is ready
    ↓
Setup (5 min): Database + configuration
    ↓
Test (5 min): Verify it works
    ↓
Share (2 min): Give to students
    ↓
Teach (2+ hours): Students solve clues!
```

---

## 🎉 You're Ready!

That's it. You have:
- ✅ Complete learning platform
- ✅ Database with real data
- ✅ API backend
- ✅ Student notebooks
- ✅ Teacher guides
- ✅ Full documentation

**Next Step:** Follow Step 1 above to set up the database.

**Questions?** See `GETTING_STARTED.md` or `INSTRUCTOR_GUIDE.md`

---

**Now go find some treasures!** 🏴‍☠️💎

*P.S. The code is production-ready, well-documented, and extensible. You can easily add more clues or customize it for your needs.*

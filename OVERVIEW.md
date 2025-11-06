# Treasure Hunt Project - Overview

## What This Is

**Treasure Hunt** is a complete, production-ready T-SQL learning platform. Students discover treasures by writing SQL queries of increasing complexity. It's like a game, but students are actually mastering professional database skills.

---

## The Problem We Solve

❌ **Traditional SQL Learning**

- Boring abstract exercises
- No context or motivation
- Hard to see progress
- Difficult to assess

✅ **Treasure Hunt**

- Engaging treasure discovery narrative
- Immediate feedback on correctness
- Clear progression and gamification
- Automatic progress tracking

---

## Core Idea

```
Student sees a clue:
"Find all treasures worth more than $400k"
    ↓
Writes a T-SQL query:
SELECT * FROM Treasures WHERE Value > 400
    ↓
AI validates the answer
    ↓
✓ Correct! +10 points!
    ↓
Student discovers a treasure
    ↓
Moves to next clue (harder)
```

---

## What's Included

### 1. Complete Database (6 Tables)

- **Hunters**: 5 treasure seekers with specialties
- **Treasures**: 6 items to discover ($350k-$1200k value)
- **Locations**: 5 regions around the world
- **Clues**: 10 progressive challenges (beginner to expert)
- Plus tracking tables for associations and discoveries

### 2. Learning Materials

- **Notebook 1**: Schema overview, ERD, example queries
- **Notebook 2**: 9 hands-on T-SQL exercises
- **10 Clues**: Progressive difficulty (⭐ to ⭐⭐⭐⭐⭐)

### 3. REST API

- Query execution endpoint
- Clue listing and validation
- Progress tracking
- Interactive Swagger documentation

### 4. AI Validation Engine

- Checks if student queries are correct
- Awards points
- Tracks progress
- Suggests next challenges

### 5. Complete Documentation

- Student setup guide
- Instructor quick reference
- Technical manifest
- This overview

---

## Three Ways to Use It

### Mode 1: Jupyter (For Learning)

```bash
jupyter lab notebooks/
```

Students write queries directly in notebooks and see results immediately. Perfect for self-paced learning.

### Mode 2: REST API (For Gamification)

```bash
uvicorn src.api.main:app --reload
# Visit http://localhost:8000/docs
```

Students submit queries through an API and get scored. Great for competitions or structured courses.

### Mode 3: Both (Maximum Engagement)

Run Jupyter for learning + API for validation/scoring.

---

## Learning Progression

### Level 1: Foundation (Clues 1-3)

**15-20 minutes**

- SELECT, WHERE, COUNT
- Students learn basic query structure
- Example: "Find treasures worth more than $400k"

### Level 2: Relationships (Clues 4-7)

**30-45 minutes**

- INNER JOIN, LEFT JOIN, GROUP BY
- Students learn table connections
- Example: "Which treasures did each hunter find?"

### Level 3: Advanced (Clues 8-10)

**45-60 minutes**

- Subqueries, CASE, complex logic
- Students solve expert-level problems
- Example: "Find treasures above average value by location"

---

## Quick Start (5 Minutes)

```bash
# 1. Execute database schema
# Open config/schema.sql in SSMS and run it

# 2. Configure connection
# Copy .env.example → .env
# Edit database details

# 3. Install dependencies
pip install -r requirements.txt

# 4. Launch
jupyter lab notebooks/              # Learning mode
# OR
uvicorn src.api.main:app --reload  # API mode
```

---

## Technology Stack

- **Database**: MSSQL Server
- **Backend**: Python 3.8+ with FastAPI
- **Frontend**: Jupyter Lab + Swagger UI
- **Connection**: pyodbc with connection pooling
- **Config**: Environment variables + YAML

---

## Key Statistics

- **1000+** lines of Python code
- **6** database tables
- **10** progressive clues
- **9** practice exercises
- **10** REST API endpoints
- **5** sample hunters
- **6** treasures to discover
- **1000+** lines of documentation

---

## Perfect For

✅ **Computer Science Courses**

- Teach database fundamentals
- Reinforce T-SQL concepts
- Assess student understanding

✅ **Professional Training**

- Onboard new developers
- Build database skills
- Quick certification path

✅ **Self-Paced Learning**

- Students learn at their own speed
- Immediate feedback
- Clear progression

✅ **Team Building**

- Students compete through leaderboards
- Collaborate on harder clues
- Celebrate achievements

---

## What Makes It Special

🎮 **Engagement**: Treasure hunt narrative keeps students motivated

📈 **Progressive**: Difficulty increases as skills improve

⚡ **Immediate Feedback**: Students know instantly if they're right

📊 **Trackable**: See exactly which clues each student solved

🎯 **Real Skills**: Students learn actual professional T-SQL

🔄 **Extensible**: Easy to add more treasures/clues/hunters

📚 **Complete**: All materials included (database, code, docs)

---

## Success Metrics

After completing Treasure Hunt, students can:

✅ Design and understand relational databases
✅ Write efficient SELECT queries
✅ JOIN multiple tables
✅ Use aggregation functions
✅ Write subqueries
✅ Solve complex data problems
✅ Think logically about data relationships

---

## Getting Started as an Educator

1. **Read** `START_HERE.md` (5 min)
2. **Setup** Database with `config/schema.sql` (5 min)
3. **Configure** `.env` file (2 min)
4. **Test** Jupyter or API (2 min)
5. **Share** `GETTING_STARTED.md` with students

That's it. Students can then start learning independently.

---

## Support & Documentation

| Need               | File                                |
| ------------------ | ----------------------------------- |
| Quick setup        | `START_HERE.md`                   |
| Student guide      | `GETTING_STARTED.md`              |
| Teaching tips      | `INSTRUCTOR_GUIDE.md`             |
| Technical details  | `PROJECT_MANIFEST.md`             |
| Full documentation | `README.md`                       |
| Architecture       | `.github/copilot-instructions.md` |

---

## The Bottom Line

**Treasure Hunt** is a turnkey, complete solution for teaching T-SQL through an engaging game-like experience. With built-in database, code, API, educational materials, and full documentation, you can start teaching immediately.

Students learn faster, stay engaged, and develop real professional skills—all while having fun discovering treasures.

**Status**: ✅ Production Ready
**Setup Time**: 5 minutes
**Student Benefit**: Lifetime database skills

---

*Ready to launch your T-SQL treasure hunt? Start with `START_HERE.md`*

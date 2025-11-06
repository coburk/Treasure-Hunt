# Getting Started with Treasure Hunt

## Quick Start Guide

Welcome! Here's how to get the Treasure Hunt T-SQL Learning Platform running:

### Step 1: Prerequisites
- MSSQL Server (local or cloud)
- Python 3.8+
- Dependencies installed: `pip install -r requirements.txt`

### Step 2: Set Up Your Database

1. **Create a new MSSQL database** (e.g., `treasure_hunt`)

2. **Run the schema script** to create tables and sample data:
   ```bash
   sqlcmd -S your_server -U your_username -P your_password -d treasure_hunt -i config/schema.sql
   ```

3. **Or use Azure Data Studio**: Open `config/schema.sql` and execute it manually

### Step 3: Configure Environment

1. **Copy the example env file**:
   ```bash
   copy .env.example .env
   ```

2. **Update `.env` with your database connection**:
   ```env
   # Example for SQL Server Authentication:
   DATABASE_URL=mssql+pyodbc://username:password@server_name/treasure_hunt?driver=ODBC+Driver+17+for+SQL+Server
   
   # Or use Windows Authentication:
   # DATABASE_URL=mssql+pyodbc://@server_name/treasure_hunt?driver=ODBC+Driver+17+for+SQL+Server&Trusted_Connection=yes
   ```

3. **Or set individual environment variables**:
   ```env
   MSSQL_SERVER=your_server
   MSSQL_DATABASE=treasure_hunt
   MSSQL_USERNAME=your_username
   MSSQL_PASSWORD=your_password
   ```

### Step 4: Start Learning!

**Option A: Use Jupyter Notebooks (Recommended for Learning)**
```bash
jupyter lab notebooks/
```
- Start with `01_database_schema.ipynb` to understand the data structure
- Practice with `02_query_practice.ipynb` for T-SQL exercises
- Run queries directly against your database!

**Option B: Use the Web API**
```bash
uvicorn src.api.main:app --reload
```
- Visit `http://localhost:8000/docs` for interactive API documentation
- Submit queries and clue answers through the REST API
- Track your progress and get real-time feedback

### Step 5: Start Solving Clues

1. **View available clues**:
   ```bash
   # In notebook:
   db.get_clues()
   
   # Via API:
   GET /api/clues
   ```

2. **Work through clues by difficulty**:
   - **Beginner (Difficulty 1-2)**: Simple SELECT and WHERE clauses
   - **Intermediate (Difficulty 3-4)**: JOINs and GROUP BY
   - **Advanced (Difficulty 5-6)**: Subqueries and complex logic

3. **Submit answers**:
   - **Notebook**: Execute your query and verify the results
   - **API**: POST to `/api/clues/{clue_id}/submit`

## Project Structure

```
treasure-hunt/
├── .github/copilot-instructions.md     # AI guidance
├── config/
│   ├── schema.sql                      # Database schema
│   └── app_config.yaml                 # Application settings
├── src/
│   ├── api/main.py                     # FastAPI application
│   ├── models/agent.py                 # AI agent logic
│   └── data_processing/database.py     # Database handler
├── notebooks/
│   ├── 01_database_schema.ipynb        # Schema overview (START HERE)
│   └── 02_query_practice.ipynb         # Query exercises
├── requirements.txt                    # Python dependencies
└── README.md                           # Full documentation
```

## Common Issues & Troubleshooting

### "Can't connect to database"
- ✓ Make sure MSSQL Server is running
- ✓ Verify connection string in `.env`
- ✓ Check if ODBC Driver 17 is installed: `pip install pyodbc`
- ✓ Test with: `sqlcmd -S your_server -U username -P password`

### "Import pyodbc failed"
```bash
# Install MSSQL drivers:
pip install pyodbc sqlalchemy
```

### "Schema validation failed"
- ✓ Make sure you ran `config/schema.sql` on your database
- ✓ Verify the database name matches your `.env` file

### "API won't start"
```bash
# Make sure FastAPI is installed:
pip install fastapi uvicorn

# Run with verbose logging:
uvicorn src.api.main:app --reload --log-level debug
```

## Next Steps

1. **Read the schema**: Open `01_database_schema.ipynb`
2. **Practice queries**: Work through `02_query_practice.ipynb`
3. **Solve clues**: Use Jupyter or the API to answer Clues
4. **Track progress**: Monitor your points and discoveries
5. **Share solutions**: Help other students learn!

## Learning Path

### Phase 1: Foundation (Clue_001 to Clue_003)
- Simple SELECT queries
- WHERE clause filtering
- COUNT aggregation

### Phase 2: Relationships (Clue_004 to Clue_006)
- INNER JOINs
- Multiple table queries
- GROUP BY statements

### Phase 3: Advanced (Clue_007 to Clue_010)
- LEFT OUTER JOINs
- Subqueries
- Complex multi-table analysis

## Resources

- **MSSQL Documentation**: https://docs.microsoft.com/sql/
- **T-SQL Tutorial**: https://www.sqlshack.com/
- **Database Design**: https://en.wikipedia.org/wiki/Database_design
- **API Docs**: http://localhost:8000/docs (when running)

## Getting Help

1. Check the **hint** in the clue definition
2. Review the **sample queries** in `01_database_schema.ipynb`
3. Run queries in Jupyter to test incrementally
4. Check database structure in `config/schema.sql`
5. Ask an instructor or check project documentation

---

**Ready? Let's find some treasures! 🏴‍☠️💎**

Start with: `jupyter lab notebooks/01_database_schema.ipynb`

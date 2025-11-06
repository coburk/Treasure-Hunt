# Treasure Hunt - AI Agent T-SQL Learning Project

An interactive T-SQL learning platform where students practice MSSQL database queries to complete quests, find treasures, and learn about treasure hunters. An AI agent interprets database relationships and guides students through the discovery process.

## 🎓 Learning Objectives

- Practice **MSSQL T-SQL queries** at progressive difficulty levels (115 quests across 8 tiers)
- Understand **database relationships** and referential integrity
- Learn **data discovery techniques** through quest-based exploration
- Develop **problem-solving skills** by connecting quest solutions to treasures

## 📁 Project Structure

```
treasure-hunt/
├── .github/
│   └── copilot-instructions.md    # AI assistant guidance
├── src/                           # Main application code
│   ├── data_processing/           # Database query handling & quest result processing
│   ├── models/                    # AI agent logic for treasure discovery
│   ├── api/                       # FastAPI web service for quest queries
│   └── visualization/             # Display treasures, quests, hunters
├── notebooks/                     # T-SQL exploration & quest testing
├── data/                          # Database schema & sample data
│   ├── raw/                       # Raw schema files
│   └── processed/                 # Generated quest results
├── tests/                         # Unit & integration tests
├── config/                        # Database configuration & quests
├── outputs/                       # Query results & reports
│   └── figures/                   # Visualizations of treasures
└── models/                        # (Reserved for future use)
```

## 🚀 Quick Start

### Prerequisites
- Python 3.8+ 
- MSSQL Server (local or cloud instance)
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd treasure-hunt
   ```

2. **Create and activate virtual environment** (recommended)
   ```bash
   python -m venv venv
   # Windows:
   venv\Scripts\activate
   # macOS/Linux:
   source venv/bin/activate
   ```

3. **Install dependencies**
   ```bash
   pip install -r requirements.txt
   ```

4. **Set up environment variables**
   ```bash
   copy .env.example .env
   # Edit .env with your MSSQL connection details
   # DATABASE_URL=mssql+pyodbc://username:password@server/database?driver=ODBC+Driver+17+for+SQL+Server
   ```

5. **Initialize database**
   ```bash
   # Run schema.sql in your MSSQL instance to create tables
   sqlcmd -S server_name -U username -P password -d database_name -i config/schema.sql
   ```

## 🏃‍♂️ Running the Project

### Start Jupyter Lab (Query Exploration)
```bash
jupyter lab notebooks/
```

### Run the AI Agent API Server
```bash
uvicorn src.api.main:app --reload
```
Access the API documentation at `http://localhost:8000/docs`

### Run Tests
```bash
pytest tests/ -v
pytest tests/ --cov=src --cov-report=html
```

### Code Quality
```bash
black src/ tests/
flake8 src/ tests/
```

## 📚 Core Concepts

### Treasure Hunters
- Database records representing hunters searching for treasures
- Students query to discover hunter attributes and backgrounds

### Treasures  
- Target objects that hunters seek
- Discovered through progressive quest-based queries

### Quests
- Database challenges of increasing difficulty covering SQL fundamentals to advanced topics
- Organized by 8 tiers: `Quest_T1_01` (SELECT basics) → `Quest_T8_10` (real-world analysis)
- Examples:
  - Tier 1: "SELECT all treasures from the database"
  - Tier 2: "Find treasures worth more than $X thousand using WHERE"
  - Tier 5: "Connect hunters to treasures through JOIN operations"

### Query Progression  
1. **Tier 1-2**: SELECT and WHERE fundamentals
2. **Tier 3-4**: ORDER BY, LIMIT, GROUP BY, DISTINCT
3. **Tier 5**: JOIN operations and relationships
4. **Tier 6-8**: Advanced functions, CTEs, and real-world analysis

## 🔍 Sample Workflow

1. **View Schema**: Run `01_database_schema.ipynb` to understand tables
2. **Practice Queries**: Use `02_query_practice.ipynb` for guided T-SQL exercises
3. **Complete Quests**: Execute quest queries to earn points and find treasures
4. **Submit Answers**: Use the API to submit discovered treasure-hunter relationships
5. **Validate Results**: AI agent provides feedback on correctness

## 🧪 Testing

```bash
# Run all tests
pytest

# Run with coverage report
pytest --cov=src --cov-report=term-missing

# Run specific test
pytest tests/test_agent.py

# Test database connectivity
pytest tests/test_database.py -v
```

## 🔧 Configuration

### Environment Variables (.env)
```
DATABASE_URL=mssql+pyodbc://username:password@server/database?driver=ODBC+Driver+17+for+SQL+Server
API_HOST=localhost
API_PORT=8000
DEBUG=True
LOG_LEVEL=INFO
```

### Quest Configuration (config/app_config.yaml)
- 115 quest definitions organized by tier (1-8)
- Quest descriptions, hints, and difficulty levels
- Point values and prerequisite relationships
- See `QUEST_NAMING_CONVENTION.md` for complete tier structure

### Database Schema (config/schema.sql)
- Table definitions: Hunters, Treasures, Quests, QuestDiscoveries
- 3,100+ sample records for realistic learning scenarios

## 📖 Documentation Files

- **`notebooks/01_database_schema.ipynb`** - Database structure overview
- **`notebooks/02_query_practice.ipynb`** - Progressive T-SQL exercises  
- **`QUESTS_GUIDE.md`** - Complete quest progression guide (10 example quests with solutions)
- **`QUEST_NAMING_CONVENTION.md`** - All 115 quests organized by tier
- **`config/schema.sql`** - Complete database schema with 115 quest definitions

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/new-quests`)
3. Add new quests or improve existing query solutions
4. Commit your changes (`git commit -m 'Add treasure hunt quests'`)
5. Push to the branch (`git push origin feature/new-quests`)
6. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🆘 Support

- Check [.github/copilot-instructions.md](.github/copilot-instructions.md) for AI assistant guidance
- Review sample queries in `notebooks/`
- Open an issue for questions or improvements
- Contact the education team for support

---

**Happy Treasure Hunting! 🏴‍☠️� Learn T-SQL, Discover Treasures!**
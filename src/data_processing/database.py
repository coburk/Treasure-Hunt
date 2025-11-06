"""
Database Handler for Treasure Hunt Project
Manages MSSQL connections and query execution
"""

from typing import Dict, List, Any, Optional
from contextlib import contextmanager
import os
from urllib.parse import quote_plus
import logging

# Configure logging
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

try:
    import pyodbc
    PYODBC_AVAILABLE = True
except ImportError:
    PYODBC_AVAILABLE = False
    logger.warning("pyodbc not installed. Database functionality will be limited.")

try:
    from sqlalchemy import create_engine, text
    from sqlalchemy.pool import QueuePool
    SQLALCHEMY_AVAILABLE = True
except ImportError:
    SQLALCHEMY_AVAILABLE = False
    logger.warning("SQLAlchemy not installed. Some features will be limited.")


class DatabaseConnectionError(Exception):
    """Custom exception for database connection errors"""
    pass


class DatabaseQueryError(Exception):
    """Custom exception for query execution errors"""
    pass


class MSSQLDatabase:
    """Handler for MSSQL database operations"""
    
    def __init__(self, 
                 server: Optional[str] = None,
                 database: Optional[str] = None,
                 username: Optional[str] = None,
                 password: Optional[str] = None,
                 driver: str = "ODBC Driver 17 for SQL Server",
                 connection_string: Optional[str] = None):
        """
        Initialize MSSQL database connection
        
        Args:
            server: Server name/IP
            database: Database name
            username: SQL Server username
            password: SQL Server password
            driver: ODBC driver name
            connection_string: Full connection string (overrides individual parameters)
        """
        self.server = server
        self.database = database
        self.username = username
        self.password = password
        self.driver = driver
        self.connection_string = connection_string
        self.engine = None
        self.connection = None
        
        # Build connection string if not provided
        if not self.connection_string and all([self.server, self.database]):
            self._build_connection_string()
    
    def _build_connection_string(self) -> str:
        """Build MSSQL connection string"""
        if self.username and self.password:
            # SQL Server authentication
            self.connection_string = (
                f"mssql+pyodbc://{self.username}:{self.password}@"
                f"{self.server}/{self.database}?"
                f"driver={quote_plus(self.driver)}"
            )
        else:
            # Windows authentication
            self.connection_string = (
                f"mssql+pyodbc://@{self.server}/{self.database}?"
                f"driver={quote_plus(self.driver)}&"
                f"Trusted_Connection=yes"
            )
        
        return self.connection_string
    
    @classmethod
    def from_env(cls) -> 'MSSQLDatabase':
        """
        Create database instance from environment variables
        
        Expected environment variables:
        - DATABASE_URL or (MSSQL_SERVER, MSSQL_DATABASE, MSSQL_USERNAME, MSSQL_PASSWORD)
        """
        db_url = os.getenv('DATABASE_URL')
        
        if db_url:
            # Parse connection string if provided as URL
            return cls(connection_string=db_url)
        
        # Build from individual environment variables
        return cls(
            server=os.getenv('MSSQL_SERVER', 'localhost'),
            database=os.getenv('MSSQL_DATABASE', 'treasure_hunt'),
            username=os.getenv('MSSQL_USERNAME'),
            password=os.getenv('MSSQL_PASSWORD'),
            driver=os.getenv('MSSQL_DRIVER', 'ODBC Driver 17 for SQL Server')
        )
    
    def connect(self) -> bool:
        """
        Establish connection to database
        
        Returns:
            True if connection successful
        """
        try:
            if not SQLALCHEMY_AVAILABLE:
                raise DatabaseConnectionError(
                    "SQLAlchemy is required. Install with: pip install sqlalchemy"
                )
            
            if not self.connection_string:
                raise DatabaseConnectionError(
                    "Connection string not provided or could not be built"
                )
            
            logger.info(f"Connecting to database: {self.database} on {self.server}")
            
            self.engine = create_engine(
                self.connection_string,
                poolclass=QueuePool,
                pool_size=5,
                max_overflow=10
            )
            
            # Test connection
            with self.engine.connect() as conn:
                conn.execute(text("SELECT 1"))
            
            logger.info("Database connection established successfully")
            return True
            
        except Exception as e:
            logger.error(f"Database connection failed: {str(e)}")
            raise DatabaseConnectionError(f"Failed to connect to database: {str(e)}")
    
    @contextmanager
    def get_connection(self):
        """Context manager for database connections"""
        if self.engine is None:
            self.connect()
        
        connection = self.engine.connect()
        try:
            yield connection
        finally:
            connection.close()
    
    def execute_query(self, query: str, params: Optional[Dict[str, Any]] = None) -> List[Dict[str, Any]]:
        """
        Execute a T-SQL SELECT query and return results
        
        Args:
            query: T-SQL query string
            params: Query parameters for parameterized queries
            
        Returns:
            List of dictionaries representing rows
        """
        try:
            with self.get_connection() as conn:
                logger.info(f"Executing query: {query[:100]}...")
                
                result = conn.execute(text(query), params or {})
                
                # Convert ResultProxy to list of dictionaries
                rows = []
                for row in result:
                    rows.append(dict(row))
                
                logger.info(f"Query returned {len(rows)} rows")
                return rows
        
        except Exception as e:
            logger.error(f"Query execution failed: {str(e)}")
            raise DatabaseQueryError(f"Failed to execute query: {str(e)}")
    
    def execute_query_raw(self, query: str, params: Optional[Dict[str, Any]] = None) -> List[tuple]:
        """
        Execute query and return raw tuples (faster for large datasets)
        
        Args:
            query: T-SQL query string
            params: Query parameters
            
        Returns:
            List of tuples representing rows
        """
        try:
            with self.get_connection() as conn:
                result = conn.execute(text(query), params or {})
                return list(result)
        
        except Exception as e:
            logger.error(f"Raw query execution failed: {str(e)}")
            raise DatabaseQueryError(f"Failed to execute raw query: {str(e)}")
    
    def execute_non_query(self, query: str, params: Optional[Dict[str, Any]] = None) -> int:
        """
        Execute a T-SQL INSERT, UPDATE, or DELETE query
        
        Args:
            query: T-SQL query string
            params: Query parameters
            
        Returns:
            Number of rows affected
        """
        try:
            with self.get_connection() as conn:
                logger.info(f"Executing non-query: {query[:100]}...")
                
                result = conn.execute(text(query), params or {})
                conn.commit()
                
                rows_affected = result.rowcount
                logger.info(f"Query affected {rows_affected} rows")
                return rows_affected
        
        except Exception as e:
            logger.error(f"Non-query execution failed: {str(e)}")
            raise DatabaseQueryError(f"Failed to execute non-query: {str(e)}")
    
    def get_clues(self) -> List[Dict[str, Any]]:
        """Fetch all clues from database"""
        query = """
        SELECT 
            ClueID, ClueCode, ClueText, Category, Difficulty, Points, 
            RelatedTreasureID, RelatedHunterID
        FROM Clues
        ORDER BY Difficulty, ClueID
        """
        return self.execute_query(query)
    
    def get_clue_by_id(self, clue_id: int) -> Optional[Dict[str, Any]]:
        """Fetch specific clue by ID"""
        query = """
        SELECT 
            ClueID, ClueCode, ClueText, Category, Difficulty, Points, 
            HintIfNeeded, RelatedTreasureID, RelatedHunterID
        FROM Clues
        WHERE ClueID = :clue_id
        """
        results = self.execute_query(query, {'clue_id': clue_id})
        return results[0] if results else None
    
    def get_treasures(self) -> List[Dict[str, Any]]:
        """Fetch all treasures"""
        query = """
        SELECT 
            TreasureID, TreasureName, Description, Value, Category, 
            LocationID, YearDiscovered, Hidden
        FROM Treasures
        ORDER BY Value DESC
        """
        return self.execute_query(query)
    
    def get_hunters(self) -> List[Dict[str, Any]]:
        """Fetch all hunters"""
        query = """
        SELECT 
            HunterID, HunterName, Experience, Specialty, LocationID
        FROM Hunters
        ORDER BY Experience DESC
        """
        return self.execute_query(query)
    
    def get_hunter_treasures(self, hunter_id: int) -> List[Dict[str, Any]]:
        """Get treasures associated with a hunter"""
        query = """
        SELECT 
            t.TreasureID, t.TreasureName, t.Value, t.Category,
            tha.Role, tha.DiscoveryDate
        FROM Treasures t
        INNER JOIN TreasureHunterAssociations tha ON t.TreasureID = tha.TreasureID
        WHERE tha.HunterID = :hunter_id
        ORDER BY t.Value DESC
        """
        return self.execute_query(query, {'hunter_id': hunter_id})
    
    def record_clue_discovery(self, clue_id: int, student_id: str) -> bool:
        """Record that a student discovered a clue"""
        try:
            query = """
            INSERT INTO ClueDiscoveries (ClueID, StudentID, DiscoveredDate)
            VALUES (:clue_id, :student_id, GETDATE())
            """
            self.execute_non_query(query, {'clue_id': clue_id, 'student_id': student_id})
            return True
        except DatabaseQueryError:
            return False
    
    def get_student_discoveries(self, student_id: str) -> List[Dict[str, Any]]:
        """Get all clue discoveries for a student"""
        query = """
        SELECT 
            cd.DiscoveryID, cd.ClueID, c.ClueCode, c.ClueText, 
            c.Difficulty, c.Points, cd.DiscoveredDate
        FROM ClueDiscoveries cd
        INNER JOIN Clues c ON cd.ClueID = c.ClueID
        WHERE cd.StudentID = :student_id
        ORDER BY cd.DiscoveredDate DESC
        """
        return self.execute_query(query, {'student_id': student_id})
    
    def close(self):
        """Close database connection"""
        if self.engine:
            self.engine.dispose()
            logger.info("Database connection closed")

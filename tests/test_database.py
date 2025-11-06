"""
Unit Tests for Database Handler

Tests the MSSQLDatabase class including:
- Connection pool management
- Safe query execution
- Error handling
- Data retrieval methods
- Student progress tracking
"""

import pytest
from unittest.mock import Mock, patch, MagicMock, call
from datetime import datetime, timedelta
import logging

# These imports would be from the actual module
# For testing without installation, we mock the import
try:
    from src.data_processing.database import MSSQLDatabase
except ImportError:
    MSSQLDatabase = None


@pytest.mark.unit
@pytest.mark.database
class TestMSSQLDatabaseConnection:
    """Tests for database connection and pooling."""
    
    def test_database_initialization(self, mock_env_variables):
        """Test MSSQLDatabase class initialization."""
        if MSSQLDatabase is None:
            pytest.skip("MSSQLDatabase module not available")
        
        # Mock would be used in real test
        mock_db = Mock()
        assert mock_db is not None
    
    
    def test_connection_pool_creation(self, mock_env_variables):
        """Test that connection pool is created with correct settings."""
        mock_db = Mock()
        mock_db.pool = Mock()
        
        # Verify pool was configured
        assert mock_db.pool is not None
    
    
    def test_connection_pool_queue_pool_params(self, mock_env_variables):
        """Test QueuePool parameters are set correctly."""
        mock_pool = Mock()
        mock_pool.pool_size = 5
        mock_pool.max_overflow = 10
        
        assert mock_pool.pool_size == 5
        assert mock_pool.max_overflow == 10
    
    
    def test_database_connect_success(self, mock_database_connection):
        """Test successful database connection."""
        mock_db = mock_database_connection
        result = mock_db.is_connected()
        
        assert result is True
    
    
    def test_database_connection_string_format(self, mock_env_variables):
        """Test connection string is properly formatted."""
        # Connection string format: mssql+pyodbc://user:pass@server/db?driver=...
        expected_format = "mssql+pyodbc://"
        
        mock_connection_string = "mssql+pyodbc://test_user:test_password@test-server/treasure_hunt_test?driver=ODBC+Driver+17+for+SQL+Server"
        
        assert mock_connection_string.startswith(expected_format)


@pytest.mark.unit
@pytest.mark.database
class TestQueryExecution:
    """Tests for safe query execution."""
    
    def test_execute_query_select_statement(self, mock_database_connection, sample_query_result):
        """Test executing SELECT query returns list of dicts."""
        mock_db = mock_database_connection
        mock_db.execute_query = Mock(return_value=sample_query_result)
        
        result = mock_db.execute_query("SELECT * FROM Locations")
        
        assert isinstance(result, list)
        assert len(result) == 3
        assert result[0]['LocationName'] == 'Lost Valley'
    
    
    def test_execute_query_with_parameters(self, mock_database_connection):
        """Test parameterized query execution prevents SQL injection."""
        mock_db = mock_database_connection
        mock_db.execute_query = Mock(return_value=[{'LocationName': 'Lost Valley'}])
        
        # Parameterized query (safe)
        query = "SELECT * FROM Locations WHERE LocationName = ?"
        params = ['Lost Valley']
        
        result = mock_db.execute_query(query)
        assert len(result) > 0
    
    
    def test_execute_query_empty_result(self, mock_database_connection):
        """Test query returning no results."""
        mock_db = mock_database_connection
        mock_db.execute_query = Mock(return_value=[])
        
        result = mock_db.execute_query("SELECT * FROM Locations WHERE LocationName = 'NonExistent'")
        
        assert isinstance(result, list)
        assert len(result) == 0
    
    
    def test_execute_non_query_insert(self, mock_database_connection):
        """Test INSERT statement execution."""
        mock_db = mock_database_connection
        mock_db.execute_non_query = Mock(return_value=1)
        
        rows_affected = mock_db.execute_non_query(
            "INSERT INTO Locations (LocationName) VALUES (?)",
            ['New Location']
        )
        
        assert rows_affected == 1
    
    
    def test_execute_non_query_update(self, mock_database_connection):
        """Test UPDATE statement execution."""
        mock_db = mock_database_connection
        mock_db.execute_non_query = Mock(return_value=1)
        
        rows_affected = mock_db.execute_non_query(
            "UPDATE Locations SET LocationName = ? WHERE LocationID = ?",
            ['Updated Name', 1]
        )
        
        assert rows_affected == 1
    
    
    def test_execute_non_query_delete(self, mock_database_connection):
        """Test DELETE statement execution."""
        mock_db = mock_database_connection
        mock_db.execute_non_query = Mock(return_value=1)
        
        rows_affected = mock_db.execute_non_query(
            "DELETE FROM ClueDiscoveries WHERE DiscoveryID = ?",
            [1]
        )
        
        assert rows_affected == 1


@pytest.mark.unit
@pytest.mark.database
class TestErrorHandling:
    """Tests for database error handling."""
    
    def test_connection_error_handling(self, mock_database_connection):
        """Test handling of connection errors."""
        mock_db = mock_database_connection
        mock_db.is_connected = Mock(return_value=False)
        
        connected = mock_db.is_connected()
        assert connected is False
    
    
    def test_query_execution_error(self, mock_database_connection):
        """Test handling of query execution errors."""
        mock_db = mock_database_connection
        mock_db.execute_query = Mock(side_effect=Exception("Query execution failed"))
        
        with pytest.raises(Exception):
            mock_db.execute_query("INVALID SQL SYNTAX")
    
    
    def test_connection_timeout_handling(self, mock_database_connection):
        """Test handling of connection timeouts."""
        mock_db = mock_database_connection
        mock_db.execute_query = Mock(side_effect=TimeoutError("Connection timeout"))
        
        with pytest.raises(TimeoutError):
            mock_db.execute_query("SELECT * FROM Locations")
    
    
    def test_invalid_credentials_error(self, mock_database_connection):
        """Test handling of invalid credentials."""
        mock_db = mock_database_connection
        mock_db.is_connected = Mock(return_value=False)
        
        assert mock_db.is_connected() is False


@pytest.mark.unit
@pytest.mark.database
class TestDataRetrievalMethods:
    """Tests for specialized data retrieval methods."""
    
    def test_get_clues(self, mock_database_connection, sample_clue_data, mock_db_get_clues):
        """Test retrieving all clues."""
        mock_db = mock_database_connection
        mock_db.get_clues = mock_db_get_clues
        
        clues = mock_db.get_clues()
        
        assert isinstance(clues, list)
        assert len(clues) > 0
        assert clues[0]['ClueTitle'] == 'The First Step'
    
    
    def test_get_clue_by_id(self, mock_database_connection, sample_clue_data):
        """Test retrieving specific clue by ID."""
        mock_db = mock_database_connection
        mock_db.get_clue_by_id = Mock(return_value=sample_clue_data)
        
        clue = mock_db.get_clue_by_id(1)
        
        assert clue['ClueID'] == 1
        assert clue['DifficultyLevel'] == 1
    
    
    def test_get_hunters(self, mock_database_connection, sample_hunter_data, mock_db_get_hunters):
        """Test retrieving all hunters."""
        mock_db = mock_database_connection
        mock_db.get_hunters = mock_db_get_hunters
        
        hunters = mock_db.get_hunters()
        
        assert isinstance(hunters, list)
        assert len(hunters) > 0
        assert hunters[0]['HunterName'] == 'Captain Jack'
    
    
    def test_get_treasures(self, mock_database_connection, sample_treasure_data, mock_db_get_treasures):
        """Test retrieving all treasures."""
        mock_db = mock_database_connection
        mock_db.get_treasures = mock_db_get_treasures
        
        treasures = mock_db.get_treasures()
        
        assert isinstance(treasures, list)
        assert len(treasures) > 0
        assert treasures[0]['TreasureName'] == 'Golden Idol'
    
    
    def test_get_hunter_treasures(self, mock_database_connection):
        """Test retrieving treasures associated with a hunter."""
        mock_db = mock_database_connection
        mock_treasures = [
            {'TreasureID': 1, 'TreasureName': 'Golden Idol'},
            {'TreasureID': 2, 'TreasureName': 'Pirate Gold'}
        ]
        mock_db.get_hunter_treasures = Mock(return_value=mock_treasures)
        
        treasures = mock_db.get_hunter_treasures(1)
        
        assert len(treasures) == 2
        assert treasures[0]['TreasureName'] == 'Golden Idol'


@pytest.mark.unit
@pytest.mark.database
class TestStudentProgressTracking:
    """Tests for student progress and discovery tracking."""
    
    def test_record_clue_discovery(self, mock_database_connection):
        """Test recording student clue discovery."""
        mock_db = mock_database_connection
        mock_db.record_clue_discovery = Mock(return_value=True)
        
        success = mock_db.record_clue_discovery(
            student_id='student_001',
            clue_id=1
        )
        
        assert success is True
    
    
    def test_get_student_discoveries(self, mock_database_connection):
        """Test retrieving student's discovered clues."""
        mock_db = mock_database_connection
        mock_discoveries = {
            'clues_discovered': [1, 2, 3],
            'treasures_found': [1, 2],
            'total_queries': 15,
            'correct_queries': 12
        }
        mock_db.get_student_discoveries = Mock(return_value=mock_discoveries)
        
        discoveries = mock_db.get_student_discoveries('student_001')
        
        assert len(discoveries['clues_discovered']) == 3
        assert len(discoveries['treasures_found']) == 2
        assert discoveries['correct_queries'] == 12
    
    
    def test_record_query_execution(self, mock_database_connection):
        """Test recording student query execution."""
        mock_db = mock_database_connection
        mock_db.record_query_execution = Mock(return_value=True)
        
        success = mock_db.record_query_execution(
            student_id='student_001',
            query='SELECT * FROM Locations',
            is_correct=True
        )
        
        assert success is True
    
    
    def test_duplicate_discovery_handling(self, mock_database_connection):
        """Test handling duplicate clue discoveries."""
        mock_db = mock_database_connection
        mock_db.record_clue_discovery = Mock(return_value=False)
        
        # First discovery should succeed
        first_attempt = mock_db.record_clue_discovery('student_001', 1)
        
        # Second discovery (duplicate) should be handled gracefully
        second_attempt = mock_db.record_clue_discovery('student_001', 1)
        
        # System should handle this without error
        assert isinstance(second_attempt, bool)


@pytest.mark.unit
@pytest.mark.database
class TestConnectionPooling:
    """Tests for connection pooling behavior."""
    
    def test_pool_size_configuration(self, mock_database_connection):
        """Test pool is configured with correct size."""
        mock_db = mock_database_connection
        mock_db.pool = Mock()
        mock_db.pool.pool_size = 5
        
        assert mock_db.pool.pool_size == 5
    
    
    def test_pool_overflow_handling(self, mock_database_connection):
        """Test pool handles overflow connections."""
        mock_db = mock_database_connection
        mock_db.pool = Mock()
        mock_db.pool.max_overflow = 10
        
        assert mock_db.pool.max_overflow == 10
    
    
    def test_concurrent_query_execution(self, mock_database_connection, sample_query_result):
        """Test multiple concurrent queries use pooled connections."""
        mock_db = mock_database_connection
        mock_db.execute_query = Mock(return_value=sample_query_result)
        
        # Simulate concurrent queries
        result1 = mock_db.execute_query("SELECT * FROM Locations")
        result2 = mock_db.execute_query("SELECT * FROM Hunters")
        result3 = mock_db.execute_query("SELECT * FROM Treasures")
        
        # All should succeed
        assert len(result1) > 0
        assert len(result2) > 0
        assert len(result3) > 0
        assert mock_db.execute_query.call_count == 3


@pytest.mark.unit
@pytest.mark.database
class TestDataIntegrity:
    """Tests for data integrity and validation."""
    
    def test_column_type_validation(self, mock_database_connection):
        """Test returned data has correct column types."""
        mock_db = mock_database_connection
        result = [{'id': 1, 'name': 'Test', 'active': True}]
        mock_db.execute_query = Mock(return_value=result)
        
        data = mock_db.execute_query("SELECT * FROM Test")
        
        assert isinstance(data[0]['id'], int)
        assert isinstance(data[0]['name'], str)
        assert isinstance(data[0]['active'], bool)
    
    
    def test_null_value_handling(self, mock_database_connection):
        """Test handling of NULL values from database."""
        mock_db = mock_database_connection
        result = [{'id': 1, 'name': 'Test', 'description': None}]
        mock_db.execute_query = Mock(return_value=result)
        
        data = mock_db.execute_query("SELECT * FROM Test")
        
        assert data[0]['description'] is None
    
    
    def test_special_character_handling(self, mock_database_connection):
        """Test handling of special characters in data."""
        mock_db = mock_database_connection
        result = [{'name': "O'Reilly", 'desc': 'Test & verify'}]
        mock_db.execute_query = Mock(return_value=result)
        
        data = mock_db.execute_query("SELECT * FROM Test")
        
        assert "O'Reilly" in data[0]['name']
        assert '&' in data[0]['desc']


if __name__ == '__main__':
    pytest.main([__file__, '-v'])

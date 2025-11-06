"""
Pytest Configuration and Shared Fixtures for Treasure Hunt Tests

This module provides:
- Mock database connections
- Test fixtures for API testing
- Sample test data
- Cleanup routines
"""

import pytest
import json
import os
from unittest.mock import Mock, MagicMock, patch
from datetime import datetime, timedelta
from typing import List, Dict, Any

# ============================================================================
# TEST DATABASE FIXTURES
# ============================================================================

@pytest.fixture
def mock_database_connection():
    """
    Mock MSSQL database connection with pooling.
    
    Simulates successful database operations without requiring actual MSSQL.
    """
    mock_db = Mock()
    mock_db.engine = Mock()
    mock_db.pool = Mock()
    mock_db.is_connected = Mock(return_value=True)
    return mock_db


@pytest.fixture
def sample_clue_data() -> Dict[str, Any]:
    """Sample clue record from database."""
    return {
        'ClueID': 1,
        'ClueTitle': 'The First Step',
        'ClueDescription': 'Find the location where the treasure hunt begins',
        'SQLQuery': 'SELECT * FROM Locations WHERE LocationName = \'Lost Valley\'',
        'ExpectedResult': 'Lost Valley',
        'DifficultyLevel': 1,
        'CreatedDate': datetime.now().isoformat()
    }


@pytest.fixture
def sample_hunter_data() -> Dict[str, Any]:
    """Sample hunter record from database."""
    return {
        'HunterID': 1,
        'HunterName': 'Captain Jack',
        'Specialty': 'Navigation',
        'ExperienceLevel': 'Expert',
        'RecordCreatedDate': datetime.now().isoformat()
    }


@pytest.fixture
def sample_treasure_data() -> Dict[str, Any]:
    """Sample treasure record from database."""
    return {
        'TreasureID': 1,
        'TreasureName': 'Golden Idol',
        'LocationFound': 'Lost Valley',
        'DiscoveryDate': datetime.now().isoformat(),
        'Value': 50000
    }


@pytest.fixture
def sample_query_result() -> List[Dict[str, Any]]:
    """Sample query result from database."""
    return [
        {'LocationID': 1, 'LocationName': 'Lost Valley', 'Description': 'A hidden valley'},
        {'LocationID': 2, 'LocationName': 'Pirate Cove', 'Description': 'A coastal cove'},
        {'LocationID': 3, 'LocationName': 'Ancient Ruins', 'Description': 'Old structures'}
    ]


@pytest.fixture
def mock_db_execute_query(sample_query_result):
    """Mock database execute_query method."""
    mock = Mock()
    mock.return_value = sample_query_result
    return mock


@pytest.fixture
def mock_db_get_clues(sample_clue_data):
    """Mock database get_clues method."""
    mock = Mock()
    mock.return_value = [sample_clue_data]
    return mock


@pytest.fixture
def mock_db_get_hunters(sample_hunter_data):
    """Mock database get_hunters method."""
    mock = Mock()
    mock.return_value = [sample_hunter_data]
    return mock


@pytest.fixture
def mock_db_get_treasures(sample_treasure_data):
    """Mock database get_treasures method."""
    mock = Mock()
    mock.return_value = [sample_treasure_data]
    return mock


# ============================================================================
# TEST AGENT FIXTURES
# ============================================================================

@pytest.fixture
def sample_student_progress():
    """Sample student progress tracking data."""
    return {
        'student_id': 'student_001',
        'clues_discovered': [1, 2, 3],
        'treasures_found': [1, 2],
        'total_queries_executed': 15,
        'correct_queries': 12,
        'incorrect_queries': 3,
        'session_start_time': datetime.now(),
        'last_activity': datetime.now()
    }


@pytest.fixture
def sample_clue_answer():
    """Sample student answer to a clue."""
    return {
        'clue_id': 1,
        'student_query': 'SELECT * FROM Locations WHERE LocationName = \'Lost Valley\'',
        'expected_result': 'Lost Valley',
        'timestamp': datetime.now()
    }


# ============================================================================
# TEST API FIXTURES
# ============================================================================

@pytest.fixture
def mock_api_request():
    """Mock FastAPI request object."""
    mock = Mock()
    mock.client = Mock()
    mock.client.host = "127.0.0.1"
    mock.headers = {"user-agent": "TestClient/1.0"}
    return mock


@pytest.fixture
def sample_query_request():
    """Sample API QueryRequest payload."""
    return {
        'student_id': 'student_001',
        'query': 'SELECT * FROM Locations WHERE LocationName = \'Lost Valley\'',
        'clue_id': 1
    }


@pytest.fixture
def sample_clue_submission():
    """Sample API clue submission payload."""
    return {
        'student_id': 'student_001',
        'answer': 'Lost Valley',
        'timestamp': datetime.now().isoformat()
    }


@pytest.fixture
def sample_treasure_submission():
    """Sample API treasure discovery payload."""
    return {
        'student_id': 'student_001',
        'treasure_id': 1,
        'discovery_date': datetime.now().isoformat()
    }


# ============================================================================
# MOCK ENVIRONMENT FIXTURES
# ============================================================================

@pytest.fixture
def mock_env_variables(monkeypatch):
    """
    Set up mock environment variables for testing.
    
    Prevents tests from requiring actual .env file or MSSQL connection.
    """
    test_env = {
        'MSSQL_SERVER': 'test-server',
        'MSSQL_DATABASE': 'treasure_hunt_test',
        'MSSQL_USERNAME': 'test_user',
        'MSSQL_PASSWORD': 'test_password',
        'API_HOST': '127.0.0.1',
        'API_PORT': '8000',
        'API_DEBUG': 'False'
    }
    for key, value in test_env.items():
        monkeypatch.setenv(key, value)
    return test_env


# ============================================================================
# PYTEST MARKERS
# ============================================================================

def pytest_configure(config):
    """Register custom pytest markers."""
    config.addinivalue_line(
        "markers", "unit: mark test as a unit test"
    )
    config.addinivalue_line(
        "markers", "integration: mark test as an integration test"
    )
    config.addinivalue_line(
        "markers", "database: mark test as database-related"
    )
    config.addinivalue_line(
        "markers", "api: mark test as API-related"
    )
    config.addinivalue_line(
        "markers", "agent: mark test as agent-related"
    )
    config.addinivalue_line(
        "markers", "slow: mark test as slow running"
    )


# ============================================================================
# TEST SESSION HOOKS
# ============================================================================

@pytest.fixture(scope="session", autouse=True)
def setup_test_environment():
    """Set up test environment before running tests."""
    # Create test output directory if it doesn't exist
    test_output_dir = os.path.join(os.path.dirname(__file__), '..', 'test_output')
    os.makedirs(test_output_dir, exist_ok=True)
    
    yield
    
    # Cleanup after all tests complete
    # (Add cleanup logic here if needed)


@pytest.fixture
def test_timestamp():
    """Provide a consistent test timestamp."""
    return datetime(2025, 11, 5, 12, 0, 0)


# ============================================================================
# UTILITY FIXTURES
# ============================================================================

@pytest.fixture
def reset_mocks():
    """Reset all mocks after each test."""
    yield
    # Cleanup code here if needed


@pytest.fixture
def capture_logs(caplog):
    """Capture and provide test logs."""
    return caplog

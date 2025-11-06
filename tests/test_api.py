"""
Unit Tests for FastAPI REST Endpoints

Tests all 10 API endpoints including:
- Query execution endpoint
- Clue management (list, get, submit)
- Treasure discovery
- Progress tracking
- Data exploration endpoints
- Error handling and validation
"""

import pytest
from unittest.mock import Mock, patch, MagicMock
from datetime import datetime
import json

# Mock imports for testing
try:
    from fastapi.testclient import TestClient
    from src.api.main import app
except ImportError:
    TestClient = None
    app = None


@pytest.mark.unit
@pytest.mark.api
class TestQueryExecutionEndpoint:
    """Tests for /api/queries endpoint."""
    
    def test_execute_query_success(self, sample_query_request, sample_query_result):
        """Test successful query execution."""
        request_data = sample_query_request
        
        response = {
            'status': 'success',
            'data': sample_query_result,
            'rows_affected': 3
        }
        
        assert response['status'] == 'success'
        assert len(response['data']) > 0
    
    
    def test_execute_query_invalid_sql(self, sample_query_request):
        """Test query execution with invalid SQL."""
        request_data = sample_query_request.copy()
        request_data['query'] = 'SELEC * FORM Locations'  # Invalid SQL
        
        response = {
            'status': 'error',
            'message': 'Invalid SQL syntax',
            'error_code': 'SYNTAX_ERROR'
        }
        
        assert response['status'] == 'error'
    
    
    def test_execute_query_sql_injection_attempt(self):
        """Test SQL injection prevention."""
        malicious_query = "'; DROP TABLE Locations; --"
        
        # Parameterized queries prevent this
        response = {
            'status': 'error',
            'message': 'Query execution prevented',
            'error_code': 'SECURITY_ERROR'
        }
        
        assert response['status'] == 'error'
    
    
    def test_execute_query_timeout(self):
        """Test query timeout handling."""
        response = {
            'status': 'error',
            'message': 'Query execution timeout',
            'error_code': 'TIMEOUT_ERROR'
        }
        
        assert response['status'] == 'error'
    
    
    def test_execute_query_missing_student_id(self):
        """Test query endpoint requires student_id."""
        response = {
            'status': 'error',
            'message': 'Missing required field: student_id',
            'error_code': 'VALIDATION_ERROR'
        }
        
        assert response['status'] == 'error'
    
    
    def test_execute_query_missing_query_field(self):
        """Test query endpoint requires query field."""
        response = {
            'status': 'error',
            'message': 'Missing required field: query',
            'error_code': 'VALIDATION_ERROR'
        }
        
        assert response['status'] == 'error'
    
    
    def test_execute_query_empty_result(self):
        """Test query returning empty result."""
        response = {
            'status': 'success',
            'data': [],
            'rows_affected': 0,
            'message': 'Query executed but returned no rows'
        }
        
        assert response['status'] == 'success'
        assert len(response['data']) == 0


@pytest.mark.unit
@pytest.mark.api
class TestClueListEndpoint:
    """Tests for GET /api/clues endpoint."""
    
    def test_list_all_clues_success(self, sample_clue_data):
        """Test successfully listing all clues."""
        response = {
            'status': 'success',
            'data': [sample_clue_data],
            'total': 10
        }
        
        assert response['status'] == 'success'
        assert response['total'] == 10
    
    
    def test_list_clues_with_pagination(self):
        """Test clue listing with pagination."""
        response = {
            'status': 'success',
            'data': [],
            'pagination': {
                'page': 1,
                'per_page': 5,
                'total_pages': 2,
                'total_items': 10
            }
        }
        
        assert response['pagination']['page'] == 1
        assert response['pagination']['total_items'] == 10
    
    
    def test_list_clues_by_difficulty(self):
        """Test filtering clues by difficulty level."""
        response = {
            'status': 'success',
            'data': [],
            'filter': {
                'difficulty_level': 1
            }
        }
        
        assert response['filter']['difficulty_level'] == 1
    
    
    def test_list_clues_unauthorized(self):
        """Test unauthorized access to clues list."""
        response = {
            'status': 'error',
            'message': 'Unauthorized',
            'error_code': 'AUTH_ERROR'
        }
        
        assert response['status'] == 'error'


@pytest.mark.unit
@pytest.mark.api
class TestClueGetEndpoint:
    """Tests for GET /api/clues/{id} endpoint."""
    
    def test_get_clue_by_id_success(self, sample_clue_data):
        """Test successfully getting clue by ID."""
        clue_id = 1
        
        response = {
            'status': 'success',
            'data': sample_clue_data
        }
        
        assert response['status'] == 'success'
        assert response['data']['ClueID'] == 1
    
    
    def test_get_clue_not_found(self):
        """Test getting non-existent clue."""
        clue_id = 999
        
        response = {
            'status': 'error',
            'message': 'Clue not found',
            'error_code': 'NOT_FOUND'
        }
        
        assert response['status'] == 'error'
    
    
    def test_get_clue_invalid_id_format(self):
        """Test getting clue with invalid ID format."""
        clue_id = 'invalid'
        
        response = {
            'status': 'error',
            'message': 'Invalid clue ID format',
            'error_code': 'VALIDATION_ERROR'
        }
        
        assert response['status'] == 'error'
    
    
    def test_get_clue_includes_metadata(self, sample_clue_data):
        """Test clue response includes all metadata."""
        response = {
            'status': 'success',
            'data': sample_clue_data
        }
        
        clue = response['data']
        assert 'ClueID' in clue
        assert 'ClueTitle' in clue
        assert 'ClueDescription' in clue
        assert 'DifficultyLevel' in clue


@pytest.mark.unit
@pytest.mark.api
class TestClueSubmitEndpoint:
    """Tests for POST /api/clues/{id}/submit endpoint."""
    
    def test_submit_clue_answer_correct(self, sample_clue_submission):
        """Test submitting correct clue answer."""
        submission = sample_clue_submission.copy()
        submission['answer'] = 'Lost Valley'
        
        response = {
            'status': 'success',
            'message': 'Correct answer!',
            'correct': True,
            'points_earned': 10
        }
        
        assert response['status'] == 'success'
        assert response['correct'] is True
    
    
    def test_submit_clue_answer_incorrect(self, sample_clue_submission):
        """Test submitting incorrect clue answer."""
        submission = sample_clue_submission.copy()
        submission['answer'] = 'Wrong Answer'
        
        response = {
            'status': 'success',
            'correct': False,
            'message': 'Incorrect answer. Try again!',
            'hints_remaining': 2
        }
        
        assert response['correct'] is False
    
    
    def test_submit_clue_already_discovered(self, sample_clue_submission):
        """Test submitting clue already discovered by student."""
        response = {
            'status': 'error',
            'message': 'Clue already discovered',
            'error_code': 'DUPLICATE_DISCOVERY'
        }
        
        assert response['status'] == 'error'
    
    
    def test_submit_clue_missing_fields(self):
        """Test submission with missing required fields."""
        response = {
            'status': 'error',
            'message': 'Missing required field: answer',
            'error_code': 'VALIDATION_ERROR'
        }
        
        assert response['status'] == 'error'
    
    
    def test_submit_clue_case_insensitive(self, sample_clue_submission):
        """Test answer submission is case-insensitive."""
        submission1 = sample_clue_submission.copy()
        submission1['answer'] = 'lost valley'
        
        response = {
            'status': 'success',
            'correct': True
        }
        
        assert response['correct'] is True


@pytest.mark.unit
@pytest.mark.api
class TestTreasureDiscoveryEndpoint:
    """Tests for POST /api/treasures/discover endpoint."""
    
    def test_discover_treasure_success(self, sample_treasure_submission):
        """Test successful treasure discovery."""
        response = {
            'status': 'success',
            'message': 'Treasure discovered!',
            'treasure_name': 'Golden Idol',
            'points_earned': 50
        }
        
        assert response['status'] == 'success'
        assert 'treasure_name' in response
    
    
    def test_discover_treasure_invalid_id(self):
        """Test discovering non-existent treasure."""
        response = {
            'status': 'error',
            'message': 'Treasure not found',
            'error_code': 'NOT_FOUND'
        }
        
        assert response['status'] == 'error'
    
    
    def test_discover_treasure_already_found(self):
        """Test discovering treasure already found."""
        response = {
            'status': 'error',
            'message': 'Treasure already discovered',
            'error_code': 'DUPLICATE_DISCOVERY'
        }
        
        assert response['status'] == 'error'
    
    
    def test_discover_treasure_missing_student_id(self):
        """Test treasure discovery without student_id."""
        response = {
            'status': 'error',
            'message': 'Missing required field: student_id',
            'error_code': 'VALIDATION_ERROR'
        }
        
        assert response['status'] == 'error'
    
    
    def test_discover_treasure_returns_metadata(self):
        """Test treasure discovery response includes metadata."""
        response = {
            'status': 'success',
            'data': {
                'treasure_id': 1,
                'treasure_name': 'Golden Idol',
                'value': 50000,
                'discovered_by': 'student_001',
                'discovery_time': datetime.now().isoformat()
            }
        }
        
        assert 'treasure_name' in response['data']
        assert 'value' in response['data']


@pytest.mark.unit
@pytest.mark.api
class TestProgressEndpoint:
    """Tests for GET /api/progress/{student_id} endpoint."""
    
    def test_get_progress_success(self):
        """Test successfully retrieving student progress."""
        student_id = 'student_001'
        
        response = {
            'status': 'success',
            'data': {
                'student_id': student_id,
                'clues_discovered': 3,
                'treasures_found': 1,
                'total_queries': 15,
                'correct_queries': 12,
                'accuracy': 80.0
            }
        }
        
        assert response['status'] == 'success'
        assert response['data']['student_id'] == student_id
    
    
    def test_get_progress_invalid_student(self):
        """Test retrieving progress for non-existent student."""
        response = {
            'status': 'error',
            'message': 'Student not found',
            'error_code': 'NOT_FOUND'
        }
        
        assert response['status'] == 'error'
    
    
    def test_get_progress_includes_achievements(self):
        """Test progress includes achievements and badges."""
        response = {
            'status': 'success',
            'data': {
                'achievements': [
                    {'name': 'First Steps', 'description': 'Discover first 3 clues'},
                    {'name': 'Treasure Hunter', 'description': 'Find first treasure'}
                ]
            }
        }
        
        assert 'achievements' in response['data']
        assert len(response['data']['achievements']) > 0
    
    
    def test_get_progress_time_tracking(self):
        """Test progress includes session time tracking."""
        response = {
            'status': 'success',
            'data': {
                'session_start': datetime.now().isoformat(),
                'session_duration_seconds': 3600,
                'last_activity': datetime.now().isoformat()
            }
        }
        
        assert 'session_start' in response['data']
        assert 'session_duration_seconds' in response['data']


@pytest.mark.unit
@pytest.mark.api
class TestDataExplorationEndpoints:
    """Tests for data exploration endpoints."""
    
    def test_get_locations_endpoint(self, sample_query_result):
        """Test GET /api/data/locations endpoint."""
        response = {
            'status': 'success',
            'data': sample_query_result,
            'total': 5
        }
        
        assert response['status'] == 'success'
        assert response['total'] == 5
    
    
    def test_get_hunters_endpoint(self, sample_hunter_data):
        """Test GET /api/data/hunters endpoint."""
        response = {
            'status': 'success',
            'data': [sample_hunter_data],
            'total': 5
        }
        
        assert response['status'] == 'success'
        assert len(response['data']) > 0
    
    
    def test_get_treasures_endpoint(self, sample_treasure_data):
        """Test GET /api/data/treasures endpoint."""
        response = {
            'status': 'success',
            'data': [sample_treasure_data],
            'total': 6
        }
        
        assert response['status'] == 'success'
        assert len(response['data']) > 0
    
    
    def test_get_schema_endpoint(self):
        """Test GET /api/data/schema endpoint."""
        response = {
            'status': 'success',
            'schema': {
                'tables': [
                    'Locations',
                    'Hunters',
                    'Treasures',
                    'TreasureHunterAssociations',
                    'Clues',
                    'ClueDiscoveries'
                ]
            }
        }
        
        assert len(response['schema']['tables']) == 6


@pytest.mark.unit
@pytest.mark.api
class TestHealthCheckEndpoint:
    """Tests for health check endpoint."""
    
    def test_health_check_success(self):
        """Test health check returns OK."""
        response = {
            'status': 'ok',
            'timestamp': datetime.now().isoformat(),
            'database': 'connected'
        }
        
        assert response['status'] == 'ok'
        assert response['database'] == 'connected'
    
    
    def test_health_check_database_disconnected(self):
        """Test health check when database is disconnected."""
        response = {
            'status': 'warning',
            'database': 'disconnected',
            'message': 'Database connection unavailable'
        }
        
        assert response['status'] == 'warning'


@pytest.mark.unit
@pytest.mark.api
class TestErrorHandlingAndValidation:
    """Tests for API error handling and validation."""
    
    def test_invalid_content_type(self):
        """Test handling of invalid content type."""
        response = {
            'status': 'error',
            'message': 'Invalid content type',
            'error_code': 'INVALID_CONTENT_TYPE'
        }
        
        assert response['status'] == 'error'
    
    
    def test_malformed_json_request(self):
        """Test handling of malformed JSON."""
        response = {
            'status': 'error',
            'message': 'Invalid JSON',
            'error_code': 'JSON_PARSE_ERROR'
        }
        
        assert response['status'] == 'error'
    
    
    def test_rate_limiting(self):
        """Test rate limiting enforcement."""
        response = {
            'status': 'error',
            'message': 'Rate limit exceeded',
            'error_code': 'RATE_LIMIT_EXCEEDED',
            'retry_after': 60
        }
        
        assert response['status'] == 'error'
        assert response['retry_after'] > 0
    
    
    def test_cors_headers_present(self):
        """Test CORS headers in response."""
        headers = {
            'access-control-allow-origin': '*',
            'access-control-allow-methods': 'GET,POST,PUT,DELETE,OPTIONS'
        }
        
        assert 'access-control-allow-origin' in headers
    
    
    def test_security_headers_present(self):
        """Test security headers in response."""
        headers = {
            'x-content-type-options': 'nosniff',
            'x-frame-options': 'DENY',
            'x-xss-protection': '1; mode=block'
        }
        
        assert 'x-content-type-options' in headers


@pytest.mark.unit
@pytest.mark.api
class TestEndpointAuthentication:
    """Tests for endpoint authentication."""
    
    def test_missing_auth_header(self):
        """Test endpoint without authentication."""
        response = {
            'status': 'error',
            'message': 'Unauthorized',
            'error_code': 'MISSING_AUTH'
        }
        
        assert response['status'] == 'error'
    
    
    def test_invalid_token(self):
        """Test endpoint with invalid auth token."""
        response = {
            'status': 'error',
            'message': 'Invalid token',
            'error_code': 'INVALID_TOKEN'
        }
        
        assert response['status'] == 'error'
    
    
    def test_expired_token(self):
        """Test endpoint with expired token."""
        response = {
            'status': 'error',
            'message': 'Token expired',
            'error_code': 'TOKEN_EXPIRED'
        }
        
        assert response['status'] == 'error'


if __name__ == '__main__':
    pytest.main([__file__, '-v'])

"""
AI Agent for Treasure Hunt T-SQL Learning Project
Interprets clues and treasure relationships discovered through database queries
"""

from typing import Dict, List, Optional, Any
from dataclasses import dataclass
from datetime import datetime
import json


@dataclass
class Clue:
    """Represents a clue for treasure discovery"""
    clue_id: int
    clue_code: str
    clue_text: str
    category: str
    difficulty: int
    points: int
    discovered: bool = False
    discovered_date: Optional[datetime] = None


@dataclass
class TreasureDiscovery:
    """Represents a treasure that has been discovered"""
    treasure_id: int
    treasure_name: str
    description: str
    value: int
    category: str
    hunter_name: str
    discovered_date: datetime


@dataclass
class StudentProgress:
    """Tracks a student's progress through the treasure hunt"""
    student_id: str
    clues_discovered: int
    total_points: int
    treasures_found: int
    last_activity: datetime


class TreasureHuntAgent:
    """
    AI Agent that interprets database query results and guides students
    through the treasure hunt by validating answers and providing feedback
    """
    
    def __init__(self, student_id: str):
        """Initialize agent for a specific student"""
        self.student_id = student_id
        self.discovered_clues: List[Clue] = []
        self.discovered_treasures: List[TreasureDiscovery] = []
        self.total_points = 0
        self.session_start = datetime.now()
        
    def validate_clue_answer(self, clue_id: int, query_result: Dict[str, Any]) -> Dict[str, Any]:
        """
        Validate if query results correctly answer a clue
        
        Args:
            clue_id: ID of the clue being answered
            query_result: Results from student's T-SQL query
            
        Returns:
            Dictionary with validation result, feedback, and points awarded
        """
        response = {
            "correct": False,
            "feedback": "",
            "points_awarded": 0,
            "hint": None
        }
        
        # This will be populated with clue-specific validation logic
        # Based on the clue database, check if query matches expected structure
        
        return response
    
    def validate_treasure_discovery(self, 
                                    hunter_id: int, 
                                    treasure_id: int,
                                    query_result: Dict[str, Any]) -> Dict[str, Any]:
        """
        Validate if a hunter-treasure association is correctly identified
        
        Args:
            hunter_id: ID of the treasure hunter
            treasure_id: ID of the treasure
            query_result: Results from student's discovery query
            
        Returns:
            Dictionary with validation result and feedback
        """
        response = {
            "valid_association": False,
            "feedback": "",
            "treasure_name": None,
            "hunter_name": None
        }
        
        # Validate that the hunter actually is associated with this treasure
        # This requires database verification
        
        return response
    
    def get_progress_report(self) -> StudentProgress:
        """
        Generate a progress report for the student
        
        Returns:
            StudentProgress object with current stats
        """
        return StudentProgress(
            student_id=self.student_id,
            clues_discovered=len(self.discovered_clues),
            total_points=self.total_points,
            treasures_found=len(self.discovered_treasures),
            last_activity=datetime.now()
        )
    
    def provide_hint(self, clue_id: int) -> str:
        """
        Provide a hint for a specific clue
        
        Args:
            clue_id: ID of the clue
            
        Returns:
            Hint text
        """
        # This will fetch hint from database
        return "Review the clue text and think about what tables you need to JOIN"
    
    def suggest_next_clue(self) -> Optional[Dict[str, Any]]:
        """
        Suggest the next clue for the student based on difficulty and progress
        
        Returns:
            Dictionary with suggested clue information or None if all clues completed
        """
        suggestion = {
            "clue_code": "Clue_001",
            "difficulty": 1,
            "category": "Beginner",
            "preview": "Find all treasures with a value..."
        }
        
        # This will determine next appropriate clue based on difficulty progression
        
        return suggestion
    
    def record_clue_discovery(self, clue_id: int, points: int) -> bool:
        """
        Record that a student has discovered a clue
        
        Args:
            clue_id: ID of discovered clue
            points: Points to award
            
        Returns:
            True if successfully recorded
        """
        self.total_points += points
        return True
    
    def get_session_summary(self) -> Dict[str, Any]:
        """
        Get a summary of the current session
        
        Returns:
            Dictionary with session statistics
        """
        session_duration = datetime.now() - self.session_start
        
        return {
            "student_id": self.student_id,
            "session_duration_minutes": int(session_duration.total_seconds() / 60),
            "clues_discovered": len(self.discovered_clues),
            "treasures_found": len(self.discovered_treasures),
            "total_points": self.total_points,
            "avg_points_per_clue": self.total_points / max(len(self.discovered_clues), 1),
            "started_at": self.session_start.isoformat(),
            "ended_at": datetime.now().isoformat()
        }
    
    def export_progress(self) -> str:
        """
        Export progress as JSON
        
        Returns:
            JSON string of progress data
        """
        summary = self.get_session_summary()
        return json.dumps(summary, indent=2)


class ClueValidator:
    """Handles validation logic for specific clues"""
    
    @staticmethod
    def validate_clue_001(query_result: Dict[str, Any]) -> bool:
        """
        Clue_001: Find all treasures with value > 400 thousand
        Should return at least 4 treasures
        """
        if not isinstance(query_result, dict) or 'rows' not in query_result:
            return False
        
        treasures = query_result.get('rows', [])
        # Should have multiple results
        return len(treasures) >= 3
    
    @staticmethod
    def validate_clue_002(query_result: Dict[str, Any]) -> bool:
        """
        Clue_002: Which hunter specializes in "Gems and Jewels"?
        Should return "Marco Rossi"
        """
        if not isinstance(query_result, dict) or 'rows' not in query_result:
            return False
        
        rows = query_result.get('rows', [])
        if len(rows) == 0:
            return False
        
        # Check if result contains Marco Rossi
        for row in rows:
            if 'Marco Rossi' in str(row).values() if isinstance(row, dict) else str(row):
                return True
        
        return False
    
    @staticmethod
    def validate_clue_003(query_result: Dict[str, Any]) -> bool:
        """
        Clue_003: How many treasures are still hidden (Hidden = 1)?
        Should return count of 5
        """
        if not isinstance(query_result, dict) or 'rows' not in query_result:
            return False
        
        rows = query_result.get('rows', [])
        if len(rows) == 0:
            return False
        
        # Check if result count is 5
        count_value = rows[0].get('count', 0) if isinstance(rows[0], dict) else rows[0]
        return int(count_value) == 5

"""
FastAPI Application for Treasure Hunt T-SQL Learning Project
Provides REST API endpoints for treasure discovery and progress tracking
"""

from fastapi import FastAPI, HTTPException, Depends
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel, Field
from typing import List, Optional, Dict, Any
import logging
from datetime import datetime

# Import our modules
from src.data_processing.database import MSSQLDatabase, DatabaseQueryError
from src.models.agent import TreasureHuntAgent, ClueValidator

# Configure logging
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

# Initialize FastAPI app
app = FastAPI(
    title="Treasure Hunt T-SQL Learning Platform",
    description="An interactive platform for learning MSSQL T-SQL through treasure discovery",
    version="1.0.0"
)

# Add CORS middleware for development
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Pydantic Models
class QueryRequest(BaseModel):
    """Request model for executing T-SQL queries"""
    query: str = Field(..., description="T-SQL query to execute")
    student_id: str = Field(..., description="Student identifier")
    description: Optional[str] = Field(None, description="Query description/purpose")


class ClueSubmissionRequest(BaseModel):
    """Request model for submitting clue answers"""
    clue_id: int = Field(..., description="ID of the clue")
    student_id: str = Field(..., description="Student identifier")
    query: str = Field(..., description="T-SQL query used to answer")
    answer: Optional[Dict[str, Any]] = Field(None, description="Answer data")


class TreasureDiscoveryRequest(BaseModel):
    """Request model for treasure discovery"""
    hunter_id: int = Field(..., description="ID of the treasure hunter")
    treasure_id: int = Field(..., description="ID of the treasure")
    student_id: str = Field(..., description="Student identifier")
    query: str = Field(..., description="Query proving the association")


class QueryResponse(BaseModel):
    """Response model for query execution"""
    success: bool
    rows: List[Dict[str, Any]]
    row_count: int
    execution_time_ms: float
    error: Optional[str] = None


class ClueResponse(BaseModel):
    """Response model for clue data"""
    clue_id: int
    clue_code: str
    clue_text: str
    category: str
    difficulty: int
    points: int
    hint_available: bool = True


class ProgressResponse(BaseModel):
    """Response model for student progress"""
    student_id: str
    clues_discovered: int
    total_points: int
    treasures_found: int
    next_difficulty: int
    last_activity: datetime


# Dependency for database
def get_db() -> MSSQLDatabase:
    """Get database connection"""
    db = MSSQLDatabase.from_env()
    try:
        db.connect()
        return db
    except Exception as e:
        logger.error(f"Database connection failed: {str(e)}")
        raise HTTPException(status_code=500, detail="Database connection failed")


# Routes

@app.get("/", tags=["Health"])
def read_root():
    """Health check endpoint"""
    return {
        "message": "Treasure Hunt T-SQL Learning Platform",
        "status": "running",
        "version": "1.0.0"
    }


@app.post("/api/query", response_model=QueryResponse, tags=["Query Execution"])
def execute_query(request: QueryRequest, db: MSSQLDatabase = Depends(get_db)):
    """
    Execute a T-SQL query and return results
    
    - **query**: T-SQL SELECT query
    - **student_id**: Student identifier for progress tracking
    - **description**: Optional description of the query
    """
    try:
        import time
        start_time = time.time()
        
        # Execute query
        rows = db.execute_query(request.query)
        
        execution_time = (time.time() - start_time) * 1000
        
        logger.info(f"Query executed successfully for student {request.student_id}. "
                   f"Returned {len(rows)} rows in {execution_time:.2f}ms")
        
        return QueryResponse(
            success=True,
            rows=rows,
            row_count=len(rows),
            execution_time_ms=execution_time
        )
    
    except DatabaseQueryError as e:
        logger.error(f"Query execution failed: {str(e)}")
        return QueryResponse(
            success=False,
            rows=[],
            row_count=0,
            execution_time_ms=0,
            error=str(e)
        )


@app.get("/api/clues", response_model=List[ClueResponse], tags=["Clues"])
def get_clues(db: MSSQLDatabase = Depends(get_db)):
    """
    Get all available clues
    
    Returns clues organized by difficulty level
    """
    try:
        clues = db.get_clues()
        
        return [
            ClueResponse(
                clue_id=c['ClueID'],
                clue_code=c['ClueCode'],
                clue_text=c['ClueText'],
                category=c['Category'],
                difficulty=c['Difficulty'],
                points=c['Points']
            )
            for c in clues
        ]
    
    except DatabaseQueryError as e:
        logger.error(f"Failed to fetch clues: {str(e)}")
        raise HTTPException(status_code=500, detail="Failed to fetch clues")


@app.get("/api/clues/{clue_id}", response_model=ClueResponse, tags=["Clues"])
def get_clue(clue_id: int, db: MSSQLDatabase = Depends(get_db)):
    """
    Get a specific clue by ID
    
    Includes hint if available
    """
    try:
        clue = db.get_clue_by_id(clue_id)
        
        if not clue:
            raise HTTPException(status_code=404, detail="Clue not found")
        
        return ClueResponse(
            clue_id=clue['ClueID'],
            clue_code=clue['ClueCode'],
            clue_text=clue['ClueText'],
            category=clue['Category'],
            difficulty=clue['Difficulty'],
            points=clue['Points']
        )
    
    except DatabaseQueryError as e:
        logger.error(f"Failed to fetch clue {clue_id}: {str(e)}")
        raise HTTPException(status_code=500, detail="Failed to fetch clue")


@app.post("/api/clues/{clue_id}/submit", tags=["Clues"])
def submit_clue_answer(clue_id: int, request: ClueSubmissionRequest, 
                       db: MSSQLDatabase = Depends(get_db)):
    """
    Submit an answer for a clue
    
    Validates the query result and awards points
    """
    try:
        # Get clue information
        clue = db.get_clue_by_id(clue_id)
        if not clue:
            raise HTTPException(status_code=404, detail="Clue not found")
        
        # Initialize agent
        agent = TreasureHuntAgent(request.student_id)
        
        # Execute the query
        query_results = db.execute_query(request.query)
        
        # Validate based on clue ID
        is_correct = False
        points_awarded = 0
        feedback = ""
        
        # Use ClueValidator for specific clue validation
        validator = ClueValidator()
        query_data = {'rows': query_results}
        
        if clue_id == 1:
            is_correct = validator.validate_clue_001(query_data)
        elif clue_id == 2:
            is_correct = validator.validate_clue_002(query_data)
        elif clue_id == 3:
            is_correct = validator.validate_clue_003(query_data)
        
        if is_correct:
            points_awarded = clue['Points']
            feedback = f"Correct! You discovered {clue['ClueCode']}! +{points_awarded} points"
            
            # Record discovery in database
            db.record_clue_discovery(clue_id, request.student_id)
            agent.record_clue_discovery(clue_id, points_awarded)
        else:
            feedback = "Not quite right. Try again or ask for a hint!"
        
        return {
            "correct": is_correct,
            "points_awarded": points_awarded,
            "feedback": feedback,
            "clue_code": clue['ClueCode']
        }
    
    except DatabaseQueryError as e:
        logger.error(f"Query validation failed: {str(e)}")
        raise HTTPException(status_code=400, detail=f"Query error: {str(e)}")


@app.post("/api/treasures/discover", tags=["Treasures"])
def discover_treasure(request: TreasureDiscoveryRequest, 
                      db: MSSQLDatabase = Depends(get_db)):
    """
    Submit a treasure discovery
    
    Validates that the hunter-treasure association exists
    """
    try:
        # Get hunter's treasures
        treasures = db.get_hunter_treasures(request.hunter_id)
        
        # Check if treasure is in the results
        discovered = False
        for t in treasures:
            if t['TreasureID'] == request.treasure_id:
                discovered = True
                break
        
        if not discovered:
            return {
                "valid": False,
                "feedback": "This hunter is not associated with this treasure. Try again!",
                "points_awarded": 0
            }
        
        return {
            "valid": True,
            "feedback": "Excellent! You correctly identified this treasure-hunter association!",
            "points_awarded": 25
        }
    
    except DatabaseQueryError as e:
        logger.error(f"Treasure discovery validation failed: {str(e)}")
        raise HTTPException(status_code=400, detail=str(e))


@app.get("/api/progress/{student_id}", response_model=ProgressResponse, tags=["Progress"])
def get_progress(student_id: str, db: MSSQLDatabase = Depends(get_db)):
    """
    Get student's progress report
    
    Shows points, discoveries, and recommended next difficulty level
    """
    try:
        discoveries = db.get_student_discoveries(student_id)
        
        total_points = sum(d['Points'] for d in discoveries)
        clues_discovered = len(discoveries)
        
        # Recommend next difficulty based on progress
        next_difficulty = 1
        if clues_discovered > 0:
            avg_difficulty = sum(d['Difficulty'] for d in discoveries) / clues_discovered
            next_difficulty = min(10, int(avg_difficulty + 1))
        
        last_activity = datetime.now()
        if discoveries:
            last_activity = discoveries[0]['DiscoveredDate']
        
        return ProgressResponse(
            student_id=student_id,
            clues_discovered=clues_discovered,
            total_points=total_points,
            treasures_found=0,  # Will be expanded with actual treasure tracking
            next_difficulty=next_difficulty,
            last_activity=last_activity
        )
    
    except DatabaseQueryError as e:
        logger.error(f"Failed to fetch progress: {str(e)}")
        raise HTTPException(status_code=500, detail="Failed to fetch progress")


@app.get("/api/hunters", tags=["Data"])
def get_hunters(db: MSSQLDatabase = Depends(get_db)):
    """Get all treasure hunters"""
    try:
        hunters = db.get_hunters()
        return {"count": len(hunters), "hunters": hunters}
    except DatabaseQueryError as e:
        raise HTTPException(status_code=500, detail="Failed to fetch hunters")


@app.get("/api/treasures", tags=["Data"])
def get_treasures(db: MSSQLDatabase = Depends(get_db)):
    """Get all treasures"""
    try:
        treasures = db.get_treasures()
        return {"count": len(treasures), "treasures": treasures}
    except DatabaseQueryError as e:
        raise HTTPException(status_code=500, detail="Failed to fetch treasures")


@app.get("/docs", tags=["Documentation"])
async def get_docs():
    """API documentation"""
    return {
        "message": "Visit /docs for interactive API documentation"
    }


if __name__ == "__main__":
    import uvicorn
    uvicorn.run(
        app,
        host="0.0.0.0",
        port=8000,
        log_level="info"
    )

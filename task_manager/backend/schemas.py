from pydantic import BaseModel
from typing import Optional
from datetime import datetime

# Pydantic schemas for request validation and response serialization
class TaskBase(BaseModel):
    title: str
    description: Optional[str] = None
    due_date: str
    status: str = "To-Do"
    blocked_by: Optional[int] = None

class TaskCreate(TaskBase):
    pass

class TaskUpdate(BaseModel):
    title: Optional[str] = None
    description: Optional[str] = None
    due_date: Optional[str] = None
    status: Optional[str] = None
    blocked_by: Optional[int] = None

class TaskResponse(TaskBase):
    id: int
    created_at: datetime

    class Config:
        orm_mode = True

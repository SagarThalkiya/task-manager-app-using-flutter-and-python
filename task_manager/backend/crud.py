import asyncio
from sqlalchemy.orm import Session
from . import models, schemas
from typing import Optional

# Function to get all tasks with optional search and status filtering
def get_all_tasks(db: Session, search: Optional[str] = None, status: Optional[str] = None):
    query = db.query(models.Task)
    if search:
        query = query.filter(models.Task.title.contains(search) | models.Task.description.contains(search))
    if status:
        query = query.filter(models.Task.status == status)
    return query.all()

# Function to get a single task by ID
def get_task_by_id(db: Session, task_id: int):
    return db.query(models.Task).filter(models.Task.id == task_id).first()

# Function to create a new task with a simulated 2-second delay
async def create_task(db: Session, task: schemas.TaskCreate):
    await asyncio.sleep(2)  # Simulate processing delay
    db_task = models.Task(**task.dict())
    db.add(db_task)
    db.commit()
    db.refresh(db_task)
    return db_task

# Function to update an existing task with a simulated 2-second delay
async def update_task(db: Session, task_id: int, task_update: schemas.TaskUpdate):
    await asyncio.sleep(2)  # Simulate processing delay
    db_task = db.query(models.Task).filter(models.Task.id == task_id).first()
    if db_task:
        update_data = task_update.dict(exclude_unset=True)
        for key, value in update_data.items():
            setattr(db_task, key, value)
        db.commit()
        db.refresh(db_task)
    return db_task

# Function to delete a task by ID
def delete_task(db: Session, task_id: int):
    db_task = db.query(models.Task).filter(models.Task.id == task_id).first()
    if db_task:
        db.delete(db_task)
        db.commit()
        return True
    return False

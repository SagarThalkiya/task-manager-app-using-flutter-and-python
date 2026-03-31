from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from .database import engine, Base
from .routers import tasks

# Entry point for the FastAPI backend
app = FastAPI(title="Task Management API")

# Create all DB tables on startup
Base.metadata.create_all(bind=engine)

# CORS middleware to allow all origins, methods, and headers
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Include tasks router
app.include_router(tasks.router)

@app.get("/")
def root():
    return {"message": "Welcome to the Task Management API"}

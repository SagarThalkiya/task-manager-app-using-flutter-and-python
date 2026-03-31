# Task Management App

A full-stack task management application with a FastAPI backend and Flutter frontend.

## Features
- Create, Read, Update, and Delete tasks.
- Filter tasks by status.
- Search tasks by title or description.
- Set task dependencies (blocked by another task).
- Form drafts persistence using local storage.
- Simulated network delay for backend processing.

## Tech Stack
- **Backend**: Python FastAPI, SQLAlchemy, SQLite.
- **Frontend**: Flutter, Provider (state management), SharedPreferences (drafts).

## Getting Started

### Backend Setup
1. Navigate to `backend/`.
2. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```
3. Run the server:
   ```bash
   uvicorn main:app --reload
   ```
   The API will be available at `http://localhost:8000`.

### Frontend Setup
1. Navigate to `frontend/task_manager_app/`.
2. Install Flutter dependencies:
   ```bash
   flutter pub get
   ```
3. Run the app:
   ```bash
   flutter run
   ```
   *Note: If running on an Android emulator, the app is configured to connect to `10.0.2.2:8000`.*

## Folder Structure
```
task_manager/
├── backend/          # FastAPI logic
└── frontend/         # Flutter application
```

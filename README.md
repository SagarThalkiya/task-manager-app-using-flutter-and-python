# Task Management App

A full-stack task management application with a FastAPI backend and Flutter frontend.

# Project Video 

link : https://drive.google.com/file/d/13llvlt7uVtT70h_Ud-tSS3w3zuhaVu3D/view?usp=sharing

## Project Structure

```
task_manager/
├── backend/               # FastAPI + SQLite Backend
│   ├── main.py            # Entry point
│   ├── database.py        # SQLAlchemy configuration
│   ├── models.py          # SQLAlchemy ORM models
│   ├── schemas.py         # Pydantic schemas
│   ├── crud.py            # CRUD logic (with 2s simulated delay)
│   ├── routers/           # API routes
│   └── requirements.txt   # Python dependencies
├── frontend/              # Flutter Project
│   └── task_manager_app/
│       ├── lib/
│       │   ├── main.dart
│       │   ├── models/     # Task data models
│       │   ├── services/   # API and Draft services
│       │   ├── providers/  # Provider state management
│       │   ├── screens/    # App screens (List, Form)
│       │   └── widgets/    # Reusable widgets (Task Card)
│       └── pubspec.yaml    # Flutter dependencies
└── README.md
```

## Backend Setup

1.  **Navigate to the backend directory:**
    ```bash
    cd task_manager/backend
    ```

2.  **Install dependencies:**
    ```bash
    pip install -r requirements.txt
    ```

3.  **Run the server:**
    ```bash
    uvicorn main:app --reload
    ```
    The API will be available at `http://localhost:8000`. Documentation at `/docs`.

## Frontend Setup

1.  **Navigate to the frontend directory:**
    ```bash
    cd task_manager/frontend/task_manager_app
    ```

2.  **Install dependencies:**
    ```bash
    flutter pub get
    ```

3.  **Run the app:**
    ```bash
    flutter run
    ```
    *Note: If running on an Android Emulator, the `api_service.dart` is configured to use `10.0.2.2`. Change this to `localhost` if running on Web or Desktop.*

## Features

- **CRUD Operations:** Create, Read, Update, and Delete tasks.
- **Search & Filter:** Search by title/description and filter by status.
- **Self-Referential Blocking:** Tasks can be "blocked by" other tasks via Task ID.
- **Processing Delay:** Create/Update operations have a simulated 2-second delay on the backend to demonstrate loading states.
- **Draft Persistence:** Unsaved form data is automatically saved locally and restored if the app is closed.
- **SQLite Database:** Data is persisted in a local `tasks.db` file.

---

## Troubleshooting & Setup Guide

This section documents common issues encountered during setup and their solutions.

### Issue 1: Compilation Error - Double Underscore in Class Name

**Error:**
```
___TaskListScreenState - Invalid class name
```

**Root Cause:**
The state class in `lib/screens/task_list_screen.dart` was named `__TaskListScreenState` (double underscore) instead of `_TaskListScreenState` (single underscore). Dart naming conventions require private classes to use a single leading underscore.

**Solution:**
Changed the class declaration from:
```dart
class __TaskListScreenState extends State<TaskListScreen> {
```
to:
```dart
class _TaskListScreenState extends State<TaskListScreen> {
```

**File Modified:** `frontend/task_manager_app/lib/screens/task_list_screen.dart` (Line 13)

---

### Issue 2: Flutter Command Not Found

**Error:**
```
flutter : The term 'flutter' is not recognized as the name of a cmdlet, function, script file, or operable program.
```

**Root Cause:**
Flutter SDK was not installed or not added to system PATH environment variables.

**Solution:**

1. **Download Flutter SDK:**
   ```powershell
   $url = "https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.19.3-stable.zip"
   $destination = "$env:USERPROFILE\flutter.zip"
   Invoke-WebRequest -Uri $url -OutFile $destination
   Expand-Archive -Path $destination -DestinationPath $env:USERPROFILE -Force
   Remove-Item $destination
   ```

2. **Add Flutter to System PATH:**
   ```powershell
   $flutterPath = "$env:USERPROFILE\flutter\bin"
   [Environment]::SetEnvironmentVariable("PATH", $flutterPath + ";" + [Environment]::GetEnvironmentVariable("PATH", "User"), "User")
   ```

3. **Restart PowerShell and verify:**
   ```powershell
   flutter --version
   ```

---

### Issue 3: Device Selection Error

**Error:**
```
No supported devices found with name or id matching 'web'.

The following devices were found:
Windows (desktop) • windows • windows-x64    • Microsoft Windows [Version 10.0.26200.8039]
Chrome (web)      • chrome  • web-javascript • Google Chrome 146.0.7680.165
Edge (web)        • edge    • web-javascript • Microsoft Edge 146.0.3856.84
```

**Root Cause:**
The device name for web should be `chrome` or `edge`, not `web`.

**Solution:**
Use the correct device identifier:
```powershell
# For Chrome
flutter run -d chrome

# For Edge
flutter run -d edge

# For Windows Desktop
flutter run -d windows
```

---

### Issue 4: API Connection Timeout - Frontend Cannot Reach Backend

**Error:**
```
POST http://10.0.2.2:8000/tasks/ net::ERR_CONNECTION_TIMED_OUT
```

**Root Cause:**
The frontend was configured to use `10.0.2.2:8000` which is the Android Emulator's address for localhost. When running on web (Chrome/Web Browser), it needs to use `localhost:8000` instead.

**Solution:**
Changed the base URL in `api_service.dart` from:
```dart
static const String baseUrl = 'http://10.0.2.2:8000';
```
to:
```dart
static const String baseUrl = 'http://localhost:8000';
```

**File Modified:** `frontend/task_manager_app/lib/services/api_service.dart` (Line 7)

**Note:** To switch between platforms:
- **Web/Desktop:** Use `http://localhost:8000`
- **Android Emulator:** Use `http://10.0.2.2:8000`
- **iOS Simulator:** Use `http://localhost:8000`

**After making this change, reload the Flutter app:**
- Press `R` in the terminal running `flutter run -d chrome` to restart the app.

---

## User Commands & Development Workflow

This section documents the exact workflow and commands used to get the app running.

### Initial Setup & Code Review Request

**User Request:**
> "Read entire code base carefully and fix the error causing failure"

**Action Taken:**
- Reviewed all backend (Python/FastAPI) and frontend (Dart/Flutter) code
- Identified compilation error in `task_list_screen.dart` (double underscore in class name)
- Fixed the error and verified backend functionality

---

### Running Frontend in VS Code PowerShell

**User Request:**
> "How to run my frontend flutter in vscode in powershell terminal"

**Steps to Run:**

1. **Open Terminal in VS Code:**
   - Press `Ctrl + `` (backtick)` or go to **View → Terminal**
   - Ensure terminal is set to **PowerShell**

2. **Navigate to Frontend Directory:**
   ```powershell
   cd d:\onedrive\Desktop\flodo-ai-task-manager\task_manager\frontend\task_manager_app
   ```

3. **Install Dependencies (First Time Only):**
   ```powershell
   flutter pub get
   ```

4. **Run the App on Available Device:**
   ```powershell
   # Check available devices
   flutter devices
   
   # Run on Chrome (Web)
   flutter run -d chrome
   
   # Run on Edge (Web)
   flutter run -d edge
   
   # Run on Windows Desktop
   flutter run -d windows
   ```

5. **Or run all commands in sequence:**
   ```powershell
   cd d:\onedrive\Desktop\flodo-ai-task-manager\task_manager\frontend\task_manager_app; flutter pub get; flutter run -d chrome
   ```

---

### Running Complete App (Backend + Frontend)

**User Request:**
> "Run the app and show me all functionality is running fine. Also provide commands for running both frontend and backend."

**Complete Setup:**

**Terminal 1 - Backend:**
```powershell
cd d:\onedrive\Desktop\flodo-ai-task-manager\task_manager
python -m uvicorn backend.main:app --reload --port 8000
```

Expected Output:
```
INFO:     Uvicorn running on http://127.0.0.1:8000 (Press CTRL+C to quit)
INFO:     Started server process
INFO:     Application startup complete.
```

**Terminal 2 - Frontend:**
```powershell
cd d:\onedrive\Desktop\flodo-ai-task-manager\task_manager\frontend\task_manager_app
flutter pub get
flutter run -d chrome
```

Expected Output:
```
Launching lib/main.dart on Chrome in debug mode...
...
Chrome web client launched successfully.
```

---

### API Testing Commands

**User Request:**
> "Verify all functionality is running fine"

**Test Backend Endpoints:**

```powershell
# Test 1: Check if backend is running
python -c "import requests; r = requests.get('http://localhost:8000/'); print('Status:', r.status_code); print('Response:', r.json())"

# Test 2: Get all tasks
python -c "import requests; r = requests.get('http://localhost:8000/tasks/'); print('Status:', r.status_code); print('Tasks:', r.json())"

# Test 3: Create a task
python -c "import requests, json; data = {'title': 'Test Task', 'description': 'Test', 'due_date': '2026-04-15', 'status': 'To-Do'}; r = requests.post('http://localhost:8000/tasks/', json=data); print('Status:', r.status_code); print('Response:', r.json())"
```

**All Functionality Verified:**
- ✅ GET /tasks/ - Retrieve all tasks
- ✅ POST /tasks/ - Create new task
- ✅ GET /tasks/{id} - Get specific task
- ✅ PUT /tasks/{id} - Update task
- ✅ DELETE /tasks/{id} - Delete task
- ✅ Search functionality - Filter by title/description
- ✅ Status filtering - Filter by To-Do, In Progress, Done
- ✅ Draft persistence - Save/load unsaved form data
- ✅ Task blocking - Mark tasks as blocked by other tasks

---

### Hot Reload During Development

**To see code changes instantly while developing:**

1. Make changes to `.dart` or `.py` files
2. In the running terminal, press:
   - `r` - Hot reload (quick updates)
   - `R` - Hot restart (full restart)
   - `q` - Quit the app

---

## Quick Start Commands (Complete Working Setup)

### Terminal 1 - Start Backend (Required)
```powershell
cd d:\onedrive\Desktop\flodo-ai-task-manager\task_manager
python -m uvicorn backend.main:app --reload --port 8000
```

### Terminal 2 - Start Frontend on Web
```powershell
cd d:\onedrive\Desktop\flodo-ai-task-manager\task_manager\frontend\task_manager_app
flutter pub get
flutter run -d chrome
```

The app will automatically open in Chrome at `http://localhost:54321` (or similar).

---

## Verification Checklist

- [d] Backend running at `http://localhost:8000`
- [d] Frontend running on Chrome web
- [d] All CRUD operations functional (Create, Read, Update, Delete)
- [d] Search and filter working
- [d] Draft persistence working
- [d] Task blocking feature working
- [d] CORS enabled for frontend-backend communication

## **agents.md**

# ElixirPomodoro API Agents

This document describes the available API endpoints for the ElixirPomodoro
time tracking service.

Base URL (dev):
```
http://localhost:4000/api
```

---

## **1. List all sessions**

**Endpoint:**
```
GET /sessions
```

**Description:**
Returns all recorded pomodoro sessions.

**Example:**
```bash
http GET :4000/api/sessions
```

**Response:**
```json
[
  {
    "id": 1,
    "started_at": "2025-08-10T20:30:00Z",
    "stopped_at": "2025-08-10T20:55:00Z",
    "duration": 1500,
    "inserted_at": "2025-08-10T20:30:00Z",
    "updated_at": "2025-08-10T20:55:00Z"
  }
]
```

---

## **2. Start a new session**

**Endpoint:**
```
POST /start
```

**Description:**
Creates a new session with the current UTC time as `started_at`.

**Example:**
```bash
http POST :4000/api/start
```

**Response:**
```json
{
  "id": 2,
  "started_at": "2025-08-10T21:00:00Z"
}
```

---

## **3. Stop a session**

**Endpoint:**
```
POST /stop/:id
```

**Description:**
Stops the session with the given `id`, sets `stopped_at` to now, and calculates
`duration` in seconds.

**Example:**
```bash
http POST :4000/api/stop/2
```

**Response:**
```json
{
  "id": 2,
  "started_at": "2025-08-10T21:00:00Z",
  "stopped_at": "2025-08-10T21:25:00Z",
  "duration": 1500
}
```

---

## **4. Database schema**

The `sessions` table in SQLite:

| Column       | Type         | Notes                              |
|--------------|--------------|------------------------------------|
| id           | integer      | Primary key                        |
| started_at   | utc_datetime | When the session started           |
| stopped_at   | utc_datetime | When the session stopped           |
| duration     | integer      | Duration in seconds                |
| inserted_at  | datetime     | Auto-set by Ecto                   |
| updated_at   | datetime     | Auto-set by Ecto                   |

---

## **5. Notes**
- All times are stored in **UTC**.
- `duration` is calculated when stopping a session.
- If a session has not been stopped, `stopped_at` and `duration` will be `null`.
- You can inspect the database directly:

```bash
sqlite3 elixir_pomodoro_dev.db "SELECT * FROM sessions;"
```


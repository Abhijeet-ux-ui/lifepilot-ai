# LifePilot AI

An all-in-one, mobile-first AI personal assistant (installable PWA) built for students and working professionals. Manage your daily tasks, chat with an AI assistant, summarize long notes into flashcards and exam questions, generate personalized study timetables, and track daily momentum — all backed by a persistent SQLite database.

## Features

1. **Dashboard (`Home`)**
   - Animated daily progress ring combining task completion and study-goal progress
   - Quick actions for AI Chat, Notes Summarizer, Study Plan, and New Task
   - Upcoming tasks and today's study sessions with one-tap completion toggles
   - Interactive 7-day study statistics chart and exam countdown chips

2. **AI Chat Assistant (`AI Assistant → Chat`)**
   - Persisted conversation history in SQLite
   - Context-aware replies using your pending tasks and upcoming exams
   - Quick-prompt chips for daily planning, explaining tough concepts simply, study strategy, and beating overwhelm
   - Server-side AI proxy (supports **Google Gemini**, **OpenAI**, and a built-in **Local Smart Engine** fallback)

3. **AI Notes Summarizer (`AI Assistant → Notes Summarizer`)**
   - Paste raw text or upload `.txt`, `.md`, `.csv`, or `.json` note files (up to 2 MB)
   - Generates a concise summary, key takeaways, exam-style questions, and interactive **3D flip flashcards**
   - All summaries are saved to SQLite for revision anytime

4. **Smart Study Planner (`Planner → Study Plan`)**
   - Add subjects with exam dates, difficulty levels, and target hours
   - Generates a personalized 7-day study timetable weighted by exam proximity and difficulty
   - Tracks completed sessions and study time directly into your daily/weekly stats

5. **Task Manager (`Planner → Tasks`)**
   - Full CRUD (add, edit, complete, delete) with categories, deadlines, and priority levels
   - **AI Recommend Priorities** analyzes pending tasks and suggests priorities with reasoning
   - Filter by status (`All`, `Pending`, `Completed`) and category

6. **Profile & Settings (`Profile`)**
   - Editable user name, role, email, daily study goal, and focus block duration
   - Live AI engine diagnostic badge (never exposes API keys to the frontend)
   - JSON backup export, Reset Demo Data, and Clear All Data actions

## Tech Stack

- **Frontend:** React 19, TypeScript, Vite, Tailwind CSS v4, Framer Motion, Lucide Icons
- **Backend:** Node.js (Express 5), Multer (in-memory safe file upload)
- **Database:** Built-in `node:sqlite` (`DatabaseSync`, WAL mode) persisted to `./data/lifepilot.db`
- **PWA:** Web app manifest + service worker for mobile home-screen installation

## Quick Start

1. **Install dependencies**
   ```bash
   npm install
   ```

2. **Configure environment (optional for live LLM)**
   Copy `.env.example` to `.env`:
   ```bash
   cp .env.example .env
   ```
   Add either `GEMINI_API_KEY` or `OPENAI_API_KEY` on the server side.
   - Without an API key, LifePilot AI runs cleanly using its built-in **Local Smart Engine**.
   - API keys are read **exclusively on the Node.js backend** and are never sent to or bundled in the frontend.

3. **Build & run**
   ```bash
   npm run build
   npm start
   ```
   Open [http://localhost:3001](http://localhost:3001) in your browser (or open it on your phone on the same Wi-Fi network).

4. **Development mode**
   Run the backend and Vite dev server in separate terminals:
   ```bash
   npm run dev
   npm run dev:client
   ```
   Vite proxies `/api` requests to `http://localhost:3001`.

## API Overview

- `GET /api/health` & `GET /api/ai/status` — Server & AI engine status (no secrets exposed)
- `GET /api/dashboard` — Aggregated daily progress, upcoming tasks, today's sessions, weekly stats
- `GET / POST / DELETE /api/chat` — Persisted AI chat conversation
- `GET / POST / PATCH / DELETE /api/tasks` — Task CRUD
- `POST /api/tasks/recommend-priorities` — AI priority recommendations
- `GET /api/planner`, `POST / DELETE /api/planner/subjects`, `POST /api/planner/generate`, `PATCH / DELETE /api/planner/sessions/:id`
- `GET /api/notes`, `POST /api/notes/summarize`, `DELETE /api/notes/:id`
- `GET / PATCH /api/profile`, `GET /api/profile/export`, `POST /api/profile/reset`

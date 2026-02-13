# GEMINI.md

## Project Overview
**cron-job-viewer** is a utility designed to provide a comprehensive and user-friendly interface for monitoring and managing cron jobs. The project aims to bridge the gap between low-level system scheduling and high-level visibility, allowing developers and system administrators to easily track scheduled tasks.

### Key Features (Planned)
- **Dashboard:** A central view of all scheduled cron jobs and their statuses.
- **Job Details:** Detailed information for each job, including schedule (cron expression), command, and last/next execution times.
- **Execution Logs:** Integration with system logs or a dedicated database to track job outcomes (success/failure).
- **Management Interface:** (Optional) Capabilities to create, edit, or disable jobs through a web UI.

### Proposed Technology Stack
- **Backend:** Node.js with Express.js or Python with FastAPI for system interaction and API provision.
- **Frontend:** React with TypeScript, utilizing a modern UI library like Tailwind CSS or Bootstrap for a responsive dashboard.
- **Data Access:** Direct interaction with system `crontab` or a persistent database (PostgreSQL/SQLite) for job metadata and history.

## Building and Running
*Note: The project is currently in the initialization phase. No source code has been committed yet.*

### TODO / Initial Steps
1. [ ] **Scaffold Backend:** Initialize the server-side application and define API endpoints for cron job retrieval.
2. [ ] **Scaffold Frontend:** Set up the React/Next.js environment for the dashboard.
3. [ ] **Define Parser:** Implement or integrate a cron expression parser to calculate next execution times.
4. [ ] **Permissions:** Ensure the application has the necessary permissions to read/write crontab if required.

## Development Conventions
- **Typing:** Strict TypeScript usage across the stack to ensure maintainability.
- **Architecture:** Separation of concerns between the system interaction layer (parsing `crontab`) and the presentation layer (API/UI).
- **Testing:** Unit tests for cron parsing and scheduling logic; integration tests for API endpoints.

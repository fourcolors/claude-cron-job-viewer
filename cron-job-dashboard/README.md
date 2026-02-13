# Render Cron Job Dashboard

A simple dashboard to view and monitor your Render Cron Jobs.

## Setup

1.  **Clone the repository** (if applicable).
2.  **Install dependencies**:
    ```bash
    npm install
    ```
3.  **Configure Environment**:
    -   Copy `.env.example` to `.env`.
    -   Get your Render API Key from [Render Account Settings > API Keys](https://dashboard.render.com/u/settings/api-keys).
    -   Add your API Key to `.env`:
        ```
        RENDER_API_KEY=rnd_xxxxxxxxxxxxxxxxxxxxxxxx
        ```

## Run

```bash
node server.js
```

Visit `http://localhost:3000` in your browser.

## Features

-   Lists all cron jobs in your Render account.
-   Shows schedule, status, and last update time.
-   Click on a job to view detailed run history (deployments).

# Claude Scheduler

A native macOS menu bar app for scheduling Claude Code tasks using `launchd`.

## Prerequisites

- **macOS 13.0 (Ventura)** or later.
- **Claude CLI**: Must be installed at `/usr/local/bin/claude`.
- **Xcode 15+**: For building from source.

## How to Build

### Using Xcode
1. Open the `ClaudeScheduler` folder in Xcode.
2. Select the `ClaudeScheduler` scheme.
3. Press `Cmd + R` to build and run.

### Using Command Line
```bash
cd ClaudeScheduler
swift build -c release
```
The binary will be available in `.build/release/ClaudeScheduler`.

## Features

- **Menu Bar Icon**: Quick access to job status and the scheduler window.
- **Native UI**: Built with SwiftUI for a seamless macOS experience.
- **Launchd Integration**: Uses system-native scheduling for reliability.
- **Job Management**: Create, edit, and toggle jobs with ease.

## Security & Permissions

The app requires access to `~/Library/LaunchAgents` to manage scheduling files. On first run, it may prompt for file access permissions.

## Troubleshooting

- **Job not running?** Check if the Claude CLI is at `/usr/local/bin/claude` and that you can run it from the terminal.
- **Logs**: Logs are stored in `/tmp/com.claude-scheduler.[job-name].log` by default.

import SwiftUI

struct MainView: View {
    @StateObject var manager = ClaudeJobManager()
    @State private var selectedJob: ClaudeJob?
    
    var body: some View {
        NavigationSplitView {
            JobListView(manager: manager, selectedJob: $selectedJob)
                .frame(minWidth: 250)
        } detail: {
            if let job = selectedJob {
                JobEditorView(manager: manager, job: job)
                    .id(job.id) // Force redraw when selection changes
            } else {
                VStack {
                    Image(systemName: "clock.badge.checkmark")
                        .font(.system(size: 64))
                        .foregroundColor(.secondary)
                    Text("Select or create a job to get started")
                        .font(.headline)
                        .foregroundColor(.secondary)
                }
            }
        }
    }
}

@main
struct ClaudeSchedulerApp: App {
    @StateObject var manager = ClaudeJobManager()
    
    var body: some Scene {
        Window("Claude Scheduler", id: "main") {
            MainView(manager: manager)
        }
        
        MenuBarExtra("Claude Scheduler", systemImage: "clock.fill") {
            Button("Open Scheduler") {
                NSApp.activate(ignoringOtherApps: true)
                // Use OpenWindowAction if needed, but for now just focus
            }
            Divider()
            ForEach(manager.jobs.prefix(3)) { job in
                Text("\(job.name): \(job.schedule.humanReadable)")
            }
            Divider()
            Button("Quit") {
                NSApplication.shared.terminate(nil)
            }
        }
    }
}

import SwiftUI

struct JobListView: View {
    @ObservedObject var manager: ClaudeJobManager
    @Binding var selectedJob: ClaudeJob?
    
    var body: some View {
        List(selection: $selectedJob) {
            ForEach(manager.jobs) { job in
                HStack {
                    StatusIndicator(isEnabled: job.isEnabled)
                    
                    VStack(alignment: .leading) {
                        Text(job.name)
                            .font(.headline)
                        Text(job.schedule.humanReadable)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                    
                    Toggle("", isOn: Binding(
                        get: { job.isEnabled },
                        set: { _ in manager.toggleJob(job) }
                    ))
                    .toggleStyle(SwitchToggleStyle())
                    .labelsHidden()
                }
                .tag(job)
                .padding(.vertical, 4)
            }
        }
        .listStyle(SidebarListStyle())
        .toolbar {
            Button(action: {
                let newJob = ClaudeJob(name: "new-job", prompt: "", schedule: .daily(hour: 9, minute: 0))
                selectedJob = newJob
            }) {
                Image(systemName: "plus")
            }
        }
    }
}

struct StatusIndicator: View {
    var isEnabled: Bool
    
    var body: some View {
        Circle()
            .fill(isEnabled ? Color.green : Color.gray)
            .frame(width: 10, height: 10)
    }
}

import SwiftUI

struct JobEditorView: View {
    @ObservedObject var manager: ClaudeJobManager
    @State var job: ClaudeJob
    @Environment(\.dismiss) var dismiss
    
    var isNew: Bool {
        !manager.jobs.contains(where: { $0.id == job.id })
    }
    
    var body: some View {
        Form {
            Section(header: Text("Basic Info")) {
                TextField("Job Name", text: $job.name)
                TextField("Description", text: $job.description)
            }
            
            Section(header: Text("Claude Command")) {
                TextEditor(text: $job.prompt)
                    .frame(height: 100)
                    .border(Color.gray.opacity(0.2))
                
                Picker("Output Format", selection: $job.outputFormat) {
                    ForEach(ClaudeJob.OutputFormat.allCases, id: \.self) { format in
                        Text(format.rawValue).tag(format)
                    }
                }
            }
            
            Section(header: Text("Schedule")) {
                // Simplified schedule picker for now
                HStack {
                    Text("Daily at")
                    DatePicker("", selection: Binding(
                        get: {
                            if case .daily(let h, let m) = job.schedule {
                                return Calendar.current.date(bySettingHour: h, minute: m, second: 0, of: Date()) ?? Date()
                            }
                            return Date()
                        },
                        set: { date in
                            let comps = Calendar.current.dateComponents([.hour, .minute], from: date)
                            job.schedule = .daily(hour: comps.hour ?? 9, minute: comps.minute ?? 0)
                        }
                    ), displayedComponents: .hourAndMinute)
                    .labelsHidden()
                }
            }
            
            Section(header: Text("Notifications")) {
                Toggle("Notify on completion", isOn: $job.notifyOnCompletion)
                Toggle("Notify on error", isOn: $job.notifyOnError)
            }
            
            HStack {
                Button("Delete", role: .destructive) {
                    manager.deleteJob(job)
                }
                .opacity(isNew ? 0 : 1)
                
                Spacer()
                
                Button("Cancel") {
                    dismiss()
                }
                
                Button("Save") {
                    if isNew {
                        manager.addJob(job)
                    } else {
                        manager.updateJob(job)
                    }
                    dismiss()
                }
                .buttonStyle(.borderedProminent)
            }
            .padding(.vertical)
        }
        .padding()
        .frame(minWidth: 400)
    }
}

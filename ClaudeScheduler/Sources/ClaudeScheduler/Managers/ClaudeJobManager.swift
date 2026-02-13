import Foundation
import Combine

class ClaudeJobManager: ObservableObject {
    @Published var jobs: [ClaudeJob] = []
    
    private let storageURL: URL = {
        let paths = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)
        let supportDir = paths[0].appendingPathComponent("ClaudeScheduler")
        try? FileManager.default.createDirectory(at: supportDir, withIntermediateDirectories: true)
        return supportDir.appendingPathComponent("jobs.json")
    }()
    
    init() {
        loadJobs()
    }
    
    func loadJobs() {
        guard let data = try? Data(contentsOf: storageURL) else { return }
        if let decoded = try? JSONDecoder().decode([ClaudeJob].self, from: data) {
            self.jobs = decoded
        }
    }
    
    func saveJobs() {
        if let encoded = try? JSONEncoder().encode(jobs) {
            try? encoded.write(to: storageURL)
        }
    }
    
    func addJob(_ job: ClaudeJob) {
        jobs.append(job)
        saveJobs()
        try? LaunchAgentManager.shared.registerJob(job)
    }
    
    func updateJob(_ job: ClaudeJob) {
        if let index = jobs.firstIndex(where: { $0.id == job.id }) {
            let oldJob = jobs[index]
            // If name changed, unregister old label
            if oldJob.name != job.name {
                try? LaunchAgentManager.shared.unregisterJob(oldJob)
            }
            jobs[index] = job
            saveJobs()
            try? LaunchAgentManager.shared.registerJob(job)
        }
    }
    
    func deleteJob(_ job: ClaudeJob) {
        jobs.removeAll(where: { $0.id == job.id })
        saveJobs()
        try? LaunchAgentManager.shared.unregisterJob(job)
    }
    
    func toggleJob(_ job: ClaudeJob) {
        if let index = jobs.firstIndex(where: { $0.id == job.id }) {
            jobs[index].isEnabled.toggle()
            saveJobs()
            try? LaunchAgentManager.shared.registerJob(jobs[index])
        }
    }
}

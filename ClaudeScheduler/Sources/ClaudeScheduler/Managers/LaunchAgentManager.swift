import Foundation

class LaunchAgentManager {
    static let shared = LaunchAgentManager()
    
    func registerJob(_ job: ClaudeJob) throws {
        let plistData = try generatePlist(for: job)
        try plistData.write(to: job.plistURL)
        
        if job.isEnabled {
            try loadJob(job)
        } else {
            try unloadJob(job)
        }
    }
    
    func unregisterJob(_ job: ClaudeJob) throws {
        try unloadJob(job)
        if FileManager.default.fileExists(atPath: job.plistURL.path) {
            try FileManager.default.removeItem(at: job.plistURL)
        }
    }
    
    func loadJob(_ job: ClaudeJob) throws {
        let uid = getpwuid(getuid())?.pointee.pw_uid ?? 0
        try shell("launchctl", "bootstrap", "gui/\(uid)", job.plistURL.path)
    }
    
    func unloadJob(_ job: ClaudeJob) throws {
        let uid = getpwuid(getuid())?.pointee.pw_uid ?? 0
        let label = "gui/\(uid)/\(job.label)"
        // Ignore error if already unloaded
        _ = try? shell("launchctl", "bootout", label)
    }
    
    func isJobRunning(_ job: ClaudeJob) -> Bool {
        let uid = getpwuid(getuid())?.pointee.pw_uid ?? 0
        let result = try? shell("launchctl", "print", "gui/\(uid)/\(job.label)")
        return result?.contains("state = running") ?? false
    }
    
    private func generatePlist(for job: ClaudeJob) throws -> Data {
        var dict: [String: Any] = [
            "Label": job.label,
            "ProgramArguments": [
                "/usr/local/bin/claude",
                "-p", job.prompt,
                "--output-format", job.outputFormat.flag
            ],
            "RunAtLoad": false,
            "StandardOutPath": job.logPath ?? "/tmp/\(job.label).log",
            "StandardErrorPath": job.logPath ?? "/tmp/\(job.label)-error.log"
        ]
        
        // Add allowed tools if any
        if !job.allowedTools.isEmpty {
            var args = dict["ProgramArguments"] as! [String]
            args.append("--allowed-tools")
            args.append(job.allowedTools.joined(separator: ","))
            dict["ProgramArguments"] = args
        }
        
        // Add schedule
        switch job.schedule {
        case .daily(let h, let m):
            dict["StartCalendarInterval"] = ["Hour": h, "Minute": m]
        case .weekly(let d, let h, let m):
            dict["StartCalendarInterval"] = ["Weekday": d, "Hour": h, "Minute": m]
        case .multipleTimes(let intervals):
            let calendars = intervals.map { interval -> [String: Int] in
                let date = Calendar.current.startOfDay(for: Date()).addingTimeInterval(interval)
                let comps = Calendar.current.dateComponents([.hour, .minute], from: date)
                return ["Hour": comps.hour!, "Minute": comps.minute!]
            }
            dict["StartCalendarInterval"] = calendars
        case .custom(_):
            // Launchd doesn't support raw cron easily without a helper script, 
            // but we can map simple cron to StartCalendarInterval if needed.
            break
        }
        
        return try PropertyListSerialization.data(fromPropertyList: dict, format: .xml, options: 0)
    }
    
    @discardableResult
    private func shell(_ args: String...) throws -> String {
        let task = Process()
        let pipe = Pipe()
        
        task.standardOutput = pipe
        task.standardError = pipe
        task.launchPath = "/usr/bin/env"
        task.arguments = args
        
        try task.run()
        
        let data = pipe.fileHandleForReading.readDataToEndOfFile()
        let output = String(data: data, encoding: .utf8) ?? ""
        
        task.waitUntilExit()
        
        if task.terminationStatus != 0 {
            throw NSError(domain: "ShellError", code: Int(task.terminationStatus), userInfo: [NSLocalizedDescriptionKey: output])
        }
        
        return output
    }
}

import Foundation

struct ClaudeJob: Identifiable, Codable, Equatable, Hashable {
    var id: UUID = UUID()
    var name: String
    var description: String = ""
    var prompt: String
    var outputFormat: OutputFormat = .plainText
    var maxTurns: Int?
    var allowedTools: [String] = []
    
    var schedule: ScheduleType
    var logPath: String?
    var notifyOnCompletion: Bool = true
    var notifyOnError: Bool = true
    
    var isEnabled: Bool = true
    var lastRun: Date?
    var nextRun: Date?
    var lastExitCode: Int?

    enum OutputFormat: String, Codable, CaseIterable {
        case plainText = "Plain Text"
        case json = "JSON"
        case streamJson = "Stream JSON"
        
        var flag: String {
            switch self {
            case .plainText: return "text"
            case .json: return "json"
            case .streamJson: return "stream-json"
            }
        }
    }

    enum ScheduleType: Codable, Equatable, Hashable {
        case daily(hour: Int, minute: Int)
        case weekly(day: Int, hour: Int, minute: Int) // day: 1=Sunday, 7=Saturday
        case multipleTimes([TimeInterval]) // Seconds from start of day
        case custom(cron: String)
        
        var humanReadable: String {
            switch self {
            case .daily(let h, let m):
                return String(format: "Daily at %02d:%02d", h, m)
            case .weekly(let d, let h, let m):
                let days = ["Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"]
                return String(format: "Every %@ at %02d:%02d", days[max(0, min(d-1, 6))], h, m)
            case .multipleTimes(let times):
                return "\(times.count) times per day"
            case .custom(let cron):
                return "Custom: \(cron)"
            }
        }
    }
    
    var label: String {
        "com.claude-scheduler.\(name.lowercased().replacingOccurrences(of: " ", with: "-"))"
    }
    
    var plistURL: URL {
        FileManager.default.homeDirectoryForCurrentUser
            .appendingPathComponent("Library/LaunchAgents")
            .appendingPathComponent("\(label).plist")
    }
}

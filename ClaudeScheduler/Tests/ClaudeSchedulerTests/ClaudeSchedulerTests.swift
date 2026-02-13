import XCTest
@testable import ClaudeScheduler

final class ClaudeSchedulerTests: XCTestCase {
    func testJobLabel() {
        let job = ClaudeJob(name: "Test Job", prompt: "Hello", schedule: .daily(hour: 9, minute: 0))
        XCTAssertEqual(job.label, "com.claude-scheduler.test-job")
    }
    
    func testPlistURL() {
        let job = ClaudeJob(name: "Test", prompt: "Hello", schedule: .daily(hour: 9, minute: 0))
        XCTAssertTrue(job.plistURL.path.contains("Library/LaunchAgents/com.claude-scheduler.test.plist"))
    }
}

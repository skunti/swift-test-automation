import Foundation

public final class Retry {
    public static func retry(times: Int = 3, delay: TimeInterval = 0.5, block: () throws -> Bool) -> Bool {
        var attempts = 0
        while attempts < times {
            do {
                if try block() { return true }
            } catch {
                Logger.log("Retry encountered error: \(error)", level: .warn)
            }
            attempts += 1
            Thread.sleep(forTimeInterval: delay)
        }
        return false
    }
}

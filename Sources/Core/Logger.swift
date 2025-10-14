import Foundation

public enum LogLevel: String {
    case debug, info, warn, error
}

public final class Logger {
    private init() {}
    public static func log(_ message: String, level: LogLevel = .info, file: String = #file, line: Int = #line) {
        #if DEBUG
        let filename = (file as NSString).lastPathComponent
        print("[\(level.rawValue.uppercased())] \(filename):\(line) — \(message)")
        #endif
    }
}

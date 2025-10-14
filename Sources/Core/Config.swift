import Foundation

public struct Config {
    public static var baseURL: URL {
        if let env = ProcessInfo.processInfo.environment["API_BASE_URL"], let url = URL(string: env) {
            return url
        }
        return URL(string: "https://api.example.com")!
    }
    public static var timeout: TimeInterval { 30 }
}

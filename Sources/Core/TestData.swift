import Foundation

public struct TestData {
    public static func randomEmail() -> String {
        let prefix = UUID().uuidString.prefix(8)
        return "\(prefix)@example.com"
    }

    public static func randomPassword() -> String {
        return UUID().uuidString
    }
}

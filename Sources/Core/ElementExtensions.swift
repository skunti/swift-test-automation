import XCTest

public extension XCUIElement {
    func clearAndType(_ text: String) {
        guard self.exists else {
            XCTFail("Element does not exist: \(self)")
            return
        }
        self.tap()
        if let stringValue = (self.value as? String), !stringValue.isEmpty {
            // select all and delete
            let selectAll = XCUIApplication().menuItems["Select All"]
            if selectAll.waitForExistence(timeout: 0.5) {
                selectAll.tap()
            }
            self.typeText(String(repeating: XCUIKeyboardKey.delete.rawValue, count: stringValue.count))
        }
        self.typeText(text)
    }
}

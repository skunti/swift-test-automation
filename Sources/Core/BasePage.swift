import XCTest

open class BasePage {
    public let app: XCUIApplication
    public init(app: XCUIApplication) {
        self.app = app
    }

    public func waitForExistence(_ element: XCUIElement, timeout: TimeInterval = 5) -> Bool {
        return element.waitForExistence(timeout: timeout)
    }

    public func tap(_ element: XCUIElement) {
        if element.waitForExistence(timeout: 2) {
            element.tap()
        } else {
            XCTFail("Element not found to tap: \(element)")
        }
    }
}

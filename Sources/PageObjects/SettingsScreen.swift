import XCTest
import Core

public class SettingsScreen: BasePage {
    public init(app: XCUIApplication) {
        super.init(app: app)
    }

    var logoutButton: XCUIElement { app.buttons["logout_button"] }

    public func logout() {
        tap(logoutButton)
    }
}

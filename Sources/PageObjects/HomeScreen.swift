import XCTest
import Core

public class HomeScreen: BasePage {
    public init(app: XCUIApplication) {
        super.init(app: app)
    }

    var welcomeLabel: XCUIElement { app.staticTexts[Accessibility.homeWelcome] }
    var profileButton: XCUIElement { app.images[Accessibility.profileAvatar] }
    var settingsButton: XCUIElement { app.buttons[Accessibility.settingsButton] }

    public func isVisible() -> Bool {
        return waitForExistence(welcomeLabel, timeout: 5)
    }

    public func openProfile() {
        tap(profileButton)
    }

    public func openSettings() {
        tap(settingsButton)
    }
}

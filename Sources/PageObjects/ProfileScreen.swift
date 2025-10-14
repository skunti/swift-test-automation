import XCTest
import Core

public class ProfileScreen: BasePage {
    public init(app: XCUIApplication) {
        super.init(app: app)
    }

    var avatar: XCUIElement { app.images[Accessibility.profileAvatar] }
    var settingsButton: XCUIElement { app.buttons[Accessibility.settingsButton] }

    public func isVisible() -> Bool {
        return waitForExistence(avatar, timeout: 5)
    }

    public func goToSettings() {
        tap(settingsButton)
    }
}

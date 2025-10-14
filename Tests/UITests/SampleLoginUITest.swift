import XCTest
@testable import PageObjects
@testable import Core

final class SampleLoginUITest: XCTestCase {
    var app: XCUIApplication!

    override func setUp() {
        super.setUp()
        continueAfterFailure = false
        app = XCUIApplication()
        app.launchArguments = ["-UITest"]
        app.launch()
    }

    func testLoginAndOpenProfile() {
        let login = LoginScreen(app: app)
        login.enterEmail(TestData.randomEmail())
            .enterPassword(TestData.randomPassword())
        login.tapLogin()

        let home = HomeScreen(app: app)
        XCTAssertTrue(home.isVisible(), "Home screen should be visible after login")
        home.openProfile()

        let profile = ProfileScreen(app: app)
        XCTAssertTrue(profile.isVisible(), "Profile should be visible")
        profile.goToSettings()

        let settings = SettingsScreen(app: app)
        settings.logout()
    }
}

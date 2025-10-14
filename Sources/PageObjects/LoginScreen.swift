import XCTest
import Core

public class LoginScreen: BasePage {
    public init(app: XCUIApplication) {
        super.init(app: app)
    }

    var emailField: XCUIElement { app.textFields[Accessibility.loginEmail] }
    var passwordField: XCUIElement { app.secureTextFields[Accessibility.loginPassword] }
    var loginButton: XCUIElement { app.buttons[Accessibility.loginButton] }

    @discardableResult
    public func enterEmail(_ email: String) -> LoginScreen {
        emailField.clearAndType(email)
        return self
    }

    @discardableResult
    public func enterPassword(_ password: String) -> LoginScreen {
        passwordField.clearAndType(password)
        return self
    }

    public func tapLogin() {
        tap(loginButton)
    }
}

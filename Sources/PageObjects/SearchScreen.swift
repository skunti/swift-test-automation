import XCTest
import Core

public class SearchScreen: BasePage {
    public init(app: XCUIApplication) {
        super.init(app: app)
    }

    var searchField: XCUIElement { app.searchFields[Accessibility.searchField] }

    @discardableResult
    public func search(_ query: String) -> SearchScreen {
        searchField.clearAndType(query)
        app.keyboards.buttons["Search"].tap()
        return self
    }

    public func resultCell(for id: String) -> XCUIElement {
        return app.cells["\(Accessibility.searchResultCellPrefix)\(id)"]
    }
}

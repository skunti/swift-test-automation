import XCTest
@testable import Core

final class LoginAPITests: XCTestCase {
    struct LoginResponse: Decodable {
        let token: String
    }

    func testLoginAPI() {
        let exp = expectation(description: "login")
        let body = try? JSONEncoder().encode(["username":"test","password":"pass"])
        HTTPClient.shared.request("/auth/login", method: "POST", body: body, headers: ["Content-Type":"application/json"]) { (result: Result<LoginResponse, Error>) in
            switch result {
            case .success(let r):
                XCTAssertFalse(r.token.isEmpty)
            case .failure(let e):
                XCTFail("API failed: \(e)")
            }
            exp.fulfill()
        }
        waitForExpectations(timeout: Config.timeout + 5)
    }
}

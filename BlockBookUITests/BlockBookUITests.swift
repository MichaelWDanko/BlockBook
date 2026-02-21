import XCTest

final class BlockBookUITests: XCTestCase {

    var app: XCUIApplication!

    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launchArguments = ["--uitesting"]
        app.launch()
    }

    func testNeighborListIsVisible() {
        XCTAssertTrue(app.navigationBars["BlockBook"].exists)
    }

    func testAddNeighborButtonExists() {
        XCTAssertTrue(app.buttons["Add Neighbor"].exists)
    }
}

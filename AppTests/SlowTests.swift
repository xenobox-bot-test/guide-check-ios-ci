import XCTest

final class SlowTests: XCTestCase {
    func testTakesTwoMinutes() {
        RunLoop.current.run(until: Date(timeIntervalSinceNow: 120))
        XCTAssertTrue(true)
    }
}
// step 2

import XCTest

final class SlowTests: XCTestCase {
    func testTakesTwoMinutes() {
        RunLoop.current.run(until: Date(timeIntervalSinceNow: 120))
        XCTAssertTrue(true)
    }
}
// step 2
// step 3
// step 4
// step 5

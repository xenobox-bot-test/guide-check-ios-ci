import XCTest

final class HangTests: XCTestCase {
    func testNeverEnds() {
        while true { RunLoop.current.run(until: Date(timeIntervalSinceNow: 1)) }
    }
}

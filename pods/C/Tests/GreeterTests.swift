import XCTest
import SceneHost

final class GreeterTests: XCTestCase {
    func testHello() {
        XCTAssertEqual(Greeter.hello(), "hello")
    }
}

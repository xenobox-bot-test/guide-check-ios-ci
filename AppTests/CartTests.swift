import XCTest
@testable import App

final class CartTests: XCTestCase {
    func testDiscountIsSubtracted() {
        XCTAssertEqual(Cart.total(prices: [5, 5], discount: 3), 7)
    }
}

final class WeakCartTests: XCTestCase {
    func testDiscountRuns() {
        _ = Cart.total(prices: [5, 5], discount: 3)
    }
}

final class SlowTests: XCTestCase {
    func testSlow() {
        Thread.sleep(forTimeInterval: 60)
    }
}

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

final class RecentItemsTests: XCTestCase {
    func testAddsItem() {
        RecentItems.shared.add("apple")
        XCTAssertEqual(RecentItems.shared.items.last, "apple")
    }

    func testStartsEmpty() {
        XCTAssertTrue(RecentItems.shared.items.isEmpty)
    }
}

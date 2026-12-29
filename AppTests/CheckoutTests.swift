import XCTest
@testable import App

final class CheckoutTests: XCTestCase {
    func testTotal01() {
        for line in 1...300 { print("cart state line \(line) " + String(repeating: "x", count: 100)) }
        XCTAssertEqual(Cart.total(prices: [1, 3], discount: 1), 999)
    }

    func testTotal02() {
        XCTAssertEqual(Cart.total(prices: [2, 3], discount: 1), 4)
    }

    func testTotal03() {
        XCTAssertEqual(Cart.total(prices: [3, 3], discount: 1), 5)
    }

    func testTotal04() {
        XCTAssertEqual(Cart.total(prices: [4, 3], discount: 1), 6)
    }

    func testTotal05() {
        XCTAssertEqual(Cart.total(prices: [5, 3], discount: 1), 7)
    }

    func testTotal06() {
        XCTAssertEqual(Cart.total(prices: [6, 3], discount: 1), 8)
    }

    func testTotal07() {
        XCTAssertEqual(Cart.total(prices: [7, 3], discount: 1), 9)
    }

    func testTotal08() {
        XCTAssertEqual(Cart.total(prices: [8, 3], discount: 1), 10)
    }

    func testTotal09() {
        XCTAssertEqual(Cart.total(prices: [9, 3], discount: 1), 11)
    }

    func testTotal10() {
        XCTAssertEqual(Cart.total(prices: [10, 3], discount: 1), 12)
    }
}

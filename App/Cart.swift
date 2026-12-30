enum Cart {
    static func total(prices: [Int], discount: Int) -> Int {
        max(0, prices.reduce(0, +) - discount)
    }
}

final class RecentItems {
    static let shared = RecentItems()
    private(set) var items: [String] = []
    func add(_ item: String) { items.append(item) }
}

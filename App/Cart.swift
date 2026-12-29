enum Cart {
    static func total(prices: [Int], discount: Int) -> Int {
        max(0, prices.reduce(0, +) - discount)
    }
}

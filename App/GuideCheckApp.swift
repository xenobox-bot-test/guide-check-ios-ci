import SwiftUI

@main
struct GuideCheckApp: App {
    var body: some Scene {
        WindowGroup { Text("Total \(Cart.total(prices: [2, 3], discount: 1))") }
    }
}

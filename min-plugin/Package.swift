// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MinPlugin",
    platforms: [.iOS("16.4")],
    products: [.library(name: "MinPlugin", targets: ["MinPlugin"])],
    dependencies: [.package(url: "https://github.com/ionic-team/capacitor-swift-pm.git", from: "9.0.0")],
    targets: [
        .target(
            name: "MinPlugin",
            dependencies: [.product(name: "Capacitor", package: "capacitor-swift-pm")],
            path: "ios/Sources/MinPlugin")
    ]
)

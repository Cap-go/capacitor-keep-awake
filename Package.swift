// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorKeepAwake",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorKeepAwake",
            targets: ["CapacitorKeepAwakePlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "CapacitorKeepAwakePlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/CapacitorKeepAwakePlugin"),
        .testTarget(
            name: "CapacitorKeepAwakePluginTests",
            dependencies: ["CapacitorKeepAwakePlugin"],
            path: "ios/Tests/CapacitorKeepAwakePluginTests")
    ]
)

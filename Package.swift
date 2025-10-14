// swift-tools-version:5.6
import PackageDescription

let package = Package(
    name: "SwiftTestAutomation",
    platforms: [
        .macOS(.v12),
        .iOS(.v15)
    ],
    products: [
        .library(name: "Core", targets: ["Core"]),
    ],
    dependencies: [
        .package(url: "https://github.com/Alamofire/Alamofire.git", from: "5.6.0"),
        .package(url: "https://github.com/JohnSundell/Files.git", from: "4.0.0")
    ],
    targets: [
        .target(
            name: "Core",
            dependencies: ["Alamofire","Files"],
            path: "Sources/Core"
        ),
        .target(
            name: "PageObjects",
            dependencies: ["Core"],
            path: "Sources/PageObjects"
        ),
        .testTarget(
            name: "APITests",
            dependencies: ["Core"],
            path: "Tests/APITests"
        ),
        .testTarget(
            name: "UITests",
            dependencies: ["PageObjects", "Core"],
            path: "Tests/UITests"
        )
    ]
)

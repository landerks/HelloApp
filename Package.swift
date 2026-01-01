// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "HelloApp",
    platforms: [.macOS(.v12)],
    targets: [
        .executableTarget(name: "HelloApp")
    ]
)

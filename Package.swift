// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "PhosphorSwift",
    platforms: [.macOS(.v10_15), .iOS(.v13), .tvOS(.v13)],
    products: [
        .library(
            name: "PhosphorSwift",
            targets: ["PhosphorSwift"]),
    ],
    targets: [
        // Keep the source SVG catalog in the repo, but ship the precompiled CoreUI
        // catalog so consumers do not re-run actool over every icon on clean builds.
        .target(
            name: "PhosphorSwift",
            path: "Sources/PhosphorSwift",
            exclude: ["Resources/Assets.xcassets"],
            resources: [.copy("Resources/Assets.car")]),
        .testTarget(
            name: "PhosphorSwiftTests",
            dependencies: ["PhosphorSwift"]),
    ]
)

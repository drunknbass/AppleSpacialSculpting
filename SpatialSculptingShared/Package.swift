// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SpatialSculptingShared",
    platforms: [
        .visionOS(.v26)
    ],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "SpatialSculptingShared",
            targets: ["SpatialSculptingShared"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/drunknbass/DeckardKit.git", from: "0.1.0")
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "SpatialSculptingShared",
            dependencies: [
                .product(name: "DeckardKit", package: "DeckardKit")
            ],
            resources: [
                .process("Resources")
            ]
        ),

    ]
)

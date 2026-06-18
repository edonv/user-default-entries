// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription
import CompilerPluginSupport

let package = Package(
    name: "user-default-entries",
    platforms: [
        .iOS(.v13),
        .macCatalyst(.v13),
        .macOS(.v10_15),
        .tvOS(.v13),
        .visionOS(.v1),
        .watchOS(.v6),
    ],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "UserDefault",
            targets: [
                "UserDefault",
                "DefaultEntry",
            ]
        ),
        .library(
            name: "DefaultEntry",
            targets: ["DefaultEntry"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/swiftlang/swift-syntax.git", from: "603.0.2"),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "UserDefault",
            dependencies: [
                "UserDefaultable",
            ],
            resources: [.copy("../PrivacyInfo.xcprivacy")]
        ),
        .target(
            name: "UserDefaultable"
        ),
        // Macro implementation
        .macro(
            name: "DefaultEntryMacro",
            dependencies: [
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
            ]
        ),
        // Library that exposes a macro as part of its API.
        .target(
            name: "DefaultEntry",
            dependencies: [
                "UserDefaultable",
                "DefaultEntryMacro"
            ]
        ),
        .testTarget(
            name: "UserDefaultTests",
            dependencies: ["UserDefault"]
        ),
    ]
)

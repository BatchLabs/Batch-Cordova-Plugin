// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "@batch.com/cordova-plugin",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "@batch.com/cordova-plugin", targets: ["BatchCordovaPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/apache/cordova-ios.git", from: "8.1.0"),
        .package(url: "https://github.com/BatchLabs/Batch-iOS-SDK.git", .upToNextMinor(from: "3.5.0"))
    ],
    targets: [
        .target(
            name: "BatchCordovaPlugin",
            dependencies: [
                .product(name: "Cordova", package: "cordova-ios"),
                .product(name: "Batch", package: "Batch-iOS-SDK")
            ],
            path: "src/ios",
            resources: [],
            publicHeadersPath: "include",
            cSettings: [
                .headerSearchPath("interop")
            ]
        )
    ]
)

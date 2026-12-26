// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "sound_stream",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        .library(name: "sound-stream", targets: ["sound_stream"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "sound_stream",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ]
        )
    ]
)

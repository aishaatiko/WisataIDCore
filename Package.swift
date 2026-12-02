// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "WisataIDCore",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(
            name: "WisataIDCore",
            targets: ["WisataIDCore"]
        ),
    ],
    targets: [
        .target(
            name: "WisataIDCore"
        ),
    ]
)

// swift-tools-version:5.5
import PackageDescription

let package = Package(
    name: "VIDVAuth",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "VIDVAuth",
            targets: ["VIDVAuth", "VIDVAuthDependencies"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/Valify-Solutions/ios-VIDVOrchestrator-SPM.git", .exact("1.2.2")),
    ],
    targets: [
        .binaryTarget(
            name: "VIDVAuth",
            url: "https://valify-public-sdks.s3.eu-central-1.amazonaws.com/VIDVAuth.4.4.0.spm.zip",
            checksum: "d10d9b4eebd8c8dc3cf3ac5f15b674b6224b224660ed582e02b2c297073b2ef9"
        ),
        .target(
            name: "VIDVAuthDependencies",
            dependencies: [
                .target(name: "VIDVAuth"),
                .product(name: "VIDVOrchestrator", package: "ios-VIDVOrchestrator-SPM"),
            ]
        )
    ]
)

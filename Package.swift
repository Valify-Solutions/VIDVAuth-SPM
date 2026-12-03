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
            url: "https://valify-public-sdks.s3.eu-central-1.amazonaws.com/VIDVAuth.4.3.1.spm.zip",
            checksum: "b6731d1e29d2fb6609af886229f0af272f0e1bdd94e0558bf54f532d036d46ea"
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

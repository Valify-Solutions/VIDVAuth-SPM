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
        .package(url: "https://github.com/Valify-Solutions/ios-VIDVOrchestrator-SPM.git", .exact("1.2.1")),
    ],
    targets: [
        .binaryTarget(
            name: "VIDVAuth",
            url: "https://valify-public-sdks.s3.eu-central-1.amazonaws.com/VIDVAuth.4.3.0.spm.zip",
            checksum: "c3eb7864944649963af0392730ec66c3b7200e208d29f0e157745166c305ff1b"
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

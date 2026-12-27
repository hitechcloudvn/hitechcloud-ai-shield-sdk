// swift-tools-version:5.9
// Swift Package for the HiTechCloud AI Shield SDK. The sources live in swift/; this manifest sits at the
// repository root because SwiftPM resolves packages by git tag from the root.
import PackageDescription

let package = Package(
    name: "HiTechCloudAiShield",
    platforms: [.iOS(.v15), .macOS(.v12), .tvOS(.v15), .watchOS(.v8)],
    products: [
        .library(name: "HiTechCloudAiShield", targets: ["HiTechCloudAiShield"]),
    ],
    targets: [
        .target(
            name: "HiTechCloudAiShield",
            path: "swift/Sources/HiTechCloudAiShield"
        ),
        .testTarget(
            name: "HiTechCloudAiShieldTests",
            dependencies: ["HiTechCloudAiShield"],
            path: "swift/Tests/HiTechCloudAiShieldTests"
        ),
        .executableTarget(
            name: "HiTechCloudAiShieldExample",
            dependencies: ["HiTechCloudAiShield"],
            path: "swift/Examples/Basic"
        ),
    ]
)

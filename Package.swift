// swift-tools-version:5.9
// Swift Package for the HiTechCloud Managed DNS SDK. The sources live in swift/; this manifest sits at the
// repository root because SwiftPM resolves packages by git tag from the root.
import PackageDescription

let package = Package(
    name: "HiTechCloudManagedDns",
    platforms: [.iOS(.v15), .macOS(.v12), .tvOS(.v15), .watchOS(.v8)],
    products: [
        .library(name: "HiTechCloudManagedDns", targets: ["HiTechCloudManagedDns"]),
    ],
    targets: [
        .target(
            name: "HiTechCloudManagedDns",
            path: "swift/Sources/HiTechCloudManagedDns"
        ),
        .testTarget(
            name: "HiTechCloudManagedDnsTests",
            dependencies: ["HiTechCloudManagedDns"],
            path: "swift/Tests/HiTechCloudManagedDnsTests"
        ),
        .executableTarget(
            name: "HiTechCloudManagedDnsExample",
            dependencies: ["HiTechCloudManagedDns"],
            path: "swift/Examples/Basic"
        ),
    ]
)

// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorMlkitSelfieSegmentation",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorMlkitSelfieSegmentation",
            targets: ["SelfieSegmentationPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0"),
        .package(url: "https://github.com/d-date/google-mlkit-swiftpm.git", exact: "9.0.4")
    ],
    targets: [
        .target(
            name: "SelfieSegmentationPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor"),
                .product(name: "MLKitSegmentationSelfie", package: "google-mlkit-swiftpm")
            ],
            path: "ios/Sources/SelfieSegmentationPlugin",
            linkerSettings: [.unsafeFlags(["-ObjC"])])
    ]
)

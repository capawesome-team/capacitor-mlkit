// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorMlkitPoseDetection",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorMlkitPoseDetection",
            targets: ["PoseDetectionPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0"),
        .package(url: "https://github.com/d-date/google-mlkit-swiftpm.git", exact: "9.0.4")
    ],
    targets: [
        .target(
            name: "PoseDetectionPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor"),
                .product(name: "MLKitPoseDetection", package: "google-mlkit-swiftpm"),
                .product(name: "MLKitPoseDetectionAccurate", package: "google-mlkit-swiftpm")
            ],
            path: "ios/Sources/PoseDetectionPlugin",
            linkerSettings: [.unsafeFlags(["-ObjC"])])
    ]
)

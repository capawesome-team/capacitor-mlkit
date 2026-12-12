// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorMlkitFaceDetection",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorMlkitFaceDetection",
            targets: ["FaceDetectionPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0"),
        .package(url: "https://github.com/d-date/google-mlkit-swiftpm.git", exact: "9.0.4")
    ],
    targets: [
        .target(
            name: "FaceDetectionPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor"),
                .product(name: "MLKitFaceDetection", package: "google-mlkit-swiftpm")
            ],
            path: "ios/Sources/FaceDetectionPlugin",
            linkerSettings: [.unsafeFlags(["-ObjC"])])
    ]
)

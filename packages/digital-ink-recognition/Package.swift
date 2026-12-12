// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorMlkitDigitalInkRecognition",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorMlkitDigitalInkRecognition",
            targets: ["DigitalInkRecognitionPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0"),
        .package(url: "https://github.com/d-date/google-mlkit-swiftpm.git", exact: "9.0.4")
    ],
    targets: [
        .target(
            name: "DigitalInkRecognitionPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor"),
                .product(name: "MLKitDigitalInkRecognition", package: "google-mlkit-swiftpm")
            ],
            path: "ios/Sources/DigitalInkRecognitionPlugin",
            linkerSettings: [.unsafeFlags(["-ObjC"])])
    ]
)

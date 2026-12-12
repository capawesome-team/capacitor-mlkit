// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorMlkitTextRecognition",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorMlkitTextRecognition",
            targets: ["TextRecognitionPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0"),
        .package(url: "https://github.com/d-date/google-mlkit-swiftpm.git", exact: "9.0.4")
    ],
    targets: [
        .target(
            name: "TextRecognitionPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor"),
                .product(name: "MLKitTextRecognition", package: "google-mlkit-swiftpm"),
                .product(name: "MLKitTextRecognitionChinese", package: "google-mlkit-swiftpm"),
                .product(name: "MLKitTextRecognitionDevanagari", package: "google-mlkit-swiftpm"),
                .product(name: "MLKitTextRecognitionJapanese", package: "google-mlkit-swiftpm"),
                .product(name: "MLKitTextRecognitionKorean", package: "google-mlkit-swiftpm")
            ],
            path: "ios/Sources/TextRecognitionPlugin",
            linkerSettings: [.unsafeFlags(["-ObjC"])])
    ]
)

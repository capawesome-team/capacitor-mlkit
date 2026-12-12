// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorMlkitLanguageIdentification",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorMlkitLanguageIdentification",
            targets: ["LanguageIdentificationPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0"),
        .package(url: "https://github.com/d-date/google-mlkit-swiftpm.git", exact: "9.0.4")
    ],
    targets: [
        .target(
            name: "LanguageIdentificationPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor"),
                .product(name: "MLKitLanguageID", package: "google-mlkit-swiftpm")
            ],
            path: "ios/Sources/LanguageIdentificationPlugin",
            linkerSettings: [.unsafeFlags(["-ObjC"])])
    ]
)

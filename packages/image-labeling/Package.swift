// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorMlkitImageLabeling",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorMlkitImageLabeling",
            targets: ["ImageLabelingPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0"),
        .package(url: "https://github.com/d-date/google-mlkit-swiftpm.git", exact: "9.0.4")
    ],
    targets: [
        .target(
            name: "ImageLabelingPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor"),
                .product(name: "MLKitImageLabeling", package: "google-mlkit-swiftpm")
            ],
            path: "ios/Sources/ImageLabelingPlugin",
            linkerSettings: [.unsafeFlags(["-ObjC"])])
    ]
)

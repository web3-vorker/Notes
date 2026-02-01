// swift-tools-version:5.8
import PackageDescription

let package = Package(
    name: "NotesApp",
    products: [
        .executable(name: "NotesApp", targets: ["NotesApp"]),
    ],
    targets: [
        .executableTarget(
            name: "NotesApp",
            path: "Sources/NotesApp"
        )
    ]
)

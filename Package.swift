// swift-tools-version: 6.2
import PackageDescription

let package = Package(
  name: "OpenConnectMacOS",
  platforms: [
    .macOS(.v14)
  ],
  products: [
    .executable(name: "OpenConnectMacOS", targets: ["OpenConnectMacOS"])
  ],
  dependencies: [
    .package(url: "https://github.com/clerk/clerk-ios", exact: "1.8.0")
  ],
  targets: [
    .executableTarget(
      name: "OpenConnectMacOS",
      dependencies: [
        .product(name: "ClerkKit", package: "clerk-ios")
      ]
    )
  ]
)

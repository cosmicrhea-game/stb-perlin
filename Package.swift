// swift-tools-version: 6.1

import PackageDescription

let package = Package(
  name: "stb-perlin",
  products: [
    .library(name: "STBPerlin", targets: ["STBPerlin"])
  ],
  targets: [
    .target(name: "STBPerlin", dependencies: ["CSTBPerlin"]),
    .target(name: "CSTBPerlin", publicHeadersPath: "include"),
    .testTarget(name: "STBPerlinTests", dependencies: ["STBPerlin"]),
  ]
)

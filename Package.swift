// swift-tools-version: 5.7

import PackageDescription

let package = Package(
	name: "swift-files",
	platforms: [.macOS(.v13)],
	products: [
		.library(name: "Files", targets: ["Files"]),
	],
	dependencies: [],
	targets: [
		.target(
			name: "Files",
			dependencies: [],
			path: "Sources"
		)
	]
)

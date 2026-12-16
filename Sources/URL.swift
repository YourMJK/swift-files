//
//  URL.swift
//  swift-files
//
//  Created by YourMJK on 2026-12-16.
//

import Foundation

extension URL {
	public var standardizedPathComponents: [String] {
		self.standardizedFileURL.pathComponents
	}
	
	public func relativePathComponents(toDirectory base: URL) -> [String] {
		let destComponents = self.standardizedPathComponents
		let baseComponents = base.standardizedPathComponents
		var index = 0
		while index < destComponents.count && index < baseComponents.count && destComponents[index] == baseComponents[index] {
			index += 1
		}
		var relComponents = Array(repeating: "..", count: baseComponents.count - index)
		relComponents.append(contentsOf: destComponents[index...])
		return relComponents
	}
	public func relativePath(toDirectory base: URL) -> String {
		relativePathComponents(toDirectory: base).joined(separator: "/")
	}
	
	public func isInside(directory: URL) -> Bool {
		self.standardizedPathComponents.starts(with: directory.standardizedPathComponents)
	}
	
	public var absolutePath: String {
		let path = self.standardizedFileURL.path(percentEncoded: false)
		if path.last == "/" {
			return String(path.dropLast())
		}
		return path
	}
}

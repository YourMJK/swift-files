//
//  FileManager.swift
//  swift-files
//
//  Created by YourMJK on 2026-12-16.
//

import Foundation

extension FileManager {
	/// Returns a Boolean value that indicates whether a file or directory exists at a specified URL.
	public func fileExists(at url: URL) -> Bool {
		fileExists(atPath: url.absolutePath)
	}
	
	/// Returns a Boolean value that indicates whether a file or directory exists at a specified URL.
	public func fileExists(at url: URL, isDirectory: inout Bool) -> Bool {
		var _isDirectory: ObjCBool = false
		let result = fileExists(atPath: url.absolutePath, isDirectory: &_isDirectory)
		isDirectory = _isDirectory.boolValue
		return result
	}
	
	/// Creates a file with the specified content and attributes at the given location.
	public func createFile(at url: URL, contents data: Data?, attributes attr: [FileAttributeKey : Any]? = nil) -> Bool {
		createFile(atPath: url.absolutePath, contents: data, attributes: attr)
	}
	
	/// Creates a symbolic link that points to the specified destination.
	public func createSymbolicLink(at url: URL, withDestinationPath destPath: String) throws {
		try createSymbolicLink(atPath: url.absolutePath, withDestinationPath: destPath)
	}
	
	/// Creates a directory with the given attributes at the specified URL if such a directory does not already exist.
	/// Does not create intermediate directories.
	public func createDirectoryIfNotExists(at url: URL, attributes attr: [FileAttributeKey : Any]? = nil) throws {
		var isDirectory: Bool = false
		guard !fileExists(at: url, isDirectory: &isDirectory) || !isDirectory else { return }
		
		do {
			try createDirectory(at: url, withIntermediateDirectories: false, attributes: attr)
		} catch let error as CocoaError {
			guard error.code == CocoaError.fileNoSuchFile else { throw error }
			throw error.replacingURL(with: url.deletingLastPathComponent())
		}
	}
}

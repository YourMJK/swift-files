//
//  CocoaError.swift
//  swift-files
//
//  Created by YourMJK on 2026-12-16.
//

import Foundation

extension CocoaError {
	public func replacingURL(with url: URL) -> Self {
		var userInfo = self.userInfo
		userInfo["NSURL"] = url
		userInfo.removeValue(forKey: "NSFilePath")
		return Self(self.code, userInfo: userInfo)
	}
}

//
//  AppFileType.swift
//  iOSDemoApp
//
//  Created by Javier Cruz Santiago on 10/08/26.
//

import Foundation

// MARK: - AppFileType Definition
public enum AppFileType: Sendable {
    case folder
    case file
}

// MARK: - Identifiable Management
extension AppFileType: Identifiable {
    public var id: Self {
        self
    }
}

// MARK: - AppFileSFSymbolRepresentable Management
extension AppFileType: AppFileSFSymbolRepresentable {
    public var sfSymbolName: String {
        switch self {
        case .folder:
            return "folder"
        case .file:
            return "document"
        }
    }
}

//
//  AppFile.swift
//  iOSDemoApp
//
//  Created by Javier Cruz Santiago on 11/08/26.
//

import Foundation

// MARK: - AppFile Definition
public struct AppFile: Sendable, Equatable {
    public let type: AppFileType
    public let url: URL
}

// MARK: - Identifiable Management
extension AppFile: Identifiable {
    public var id: URL {
        return url
    }
}

// MARK: - CustomStringConvertible Management
extension AppFile: CustomStringConvertible {
    public var description: String {
        return url.lastPathComponent
    }
}

// MARK: - AppFileSFSymbolRepresentable Management
extension AppFile: AppFileSFSymbolRepresentable {
    public var sfSymbolName: String {
        return type.sfSymbolName
    }
}

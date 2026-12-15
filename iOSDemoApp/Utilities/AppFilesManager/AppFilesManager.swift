//
//  AppFilesManager.swift
//  iOSDemoApp
//
//  Created by Javier Cruz Santiago on 10/08/26.
//

import Foundation

public actor AppFilesManager {
    public static let documentsRoot: URL =  FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
    private let manager: FileManager
    
    public init(manager: FileManager = .default) {
        self.manager = manager
    }
    
    // MARK: - CRUD
    
    // MARK: Create
    public func createFolder(named folderName: String, at location: URL) throws {
        let folderLocation = location.appending(component: folderName)
        guard !manager.fileExists(atPath: folderLocation.path()) else { return }
        try manager.createDirectory(at: folderLocation, withIntermediateDirectories: true)
    }
    
    public func save(_ data: Data, withName name: String, in location: URL) throws {
        let fileUrl = location.appending(path: name)
        manager.createFile(atPath: fileUrl.path(), contents: data)
    }
    
    // MARK: Read
    public func content(at location: URL) throws -> [AppFile] {
        let content = try manager.contentsOfDirectory(at: location, includingPropertiesForKeys: [.isDirectoryKey])
        let files = content.compactMap { url -> AppFile? in
            guard let isDirectory = try? url.resourceValues(forKeys: [.isDirectoryKey]).isDirectory else {
                return nil
            }
            return isDirectory ? .init(type: .folder, url: url) : .init(type: .file, url: url)
        }
        return files
    }
    
    // MARK: Update
    public func move(from url: URL, to destinationUrl: URL) throws {
        try manager.moveItem(at: url, to: url)
    }
    
    // MARK: Delete
    @discardableResult
    public func delete(_ files: [AppFile], at location: URL) throws -> [AppFile] {
        var deleted: [AppFile] = .init()
        for file in files {
            try manager.removeItem(at: file.url)
            deleted.append(file)
        }
        return deleted
    }
}

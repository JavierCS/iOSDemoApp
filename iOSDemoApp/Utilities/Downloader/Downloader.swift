//
//  Downloader.swift
//  iOSDemoApp
//
//  Created by Javier Cruz Santiago on 11/08/26.
//

import Foundation

public struct Downloader {
    static let identifier: String = "DownloaderIdentifier"
    static let queueLabel: String = "DownloaderQueue"
    
    let session: URLSession
    let queue: DispatchQueue
    
    public init(session: URLSession = .shared) {
        self.session = session
        self.queue = DispatchQueue(label: Self.queueLabel)
    }
    
    public func downloadFile(at url: URL) async throws -> Data {
        let (data, response) = try await session.data(from: url)
        return data
    }
    
    public func backgroundDownload(for url: URL) {
        let backgroundSessionConfiguration = URLSessionConfiguration.background(withIdentifier: Self.identifier)
        
    }
}

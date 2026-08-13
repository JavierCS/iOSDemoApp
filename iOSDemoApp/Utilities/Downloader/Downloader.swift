//
//  Downloader.swift
//  iOSDemoApp
//
//  Created by Javier Cruz Santiago on 11/08/26.
//

import Foundation

public typealias DownloadResult = (data: Data, response: URLResponse)

public struct Downloader: Sendable {
    static let identifier: String = "DownloaderIdentifier"
    static let queueLabel: String = "DownloaderQueue"
    
    let session: URLSession
    let queue: DispatchQueue
    
    public init(session: URLSession = .shared) {
        self.session = session
        self.queue = DispatchQueue(label: Self.queueLabel)
    }
    
    public func downloadFile(at url: URL) async throws -> DownloadResult {
        let downloadResult = try await session.data(from: url)
        return downloadResult
    }
    
    public func backgroundDownload(for url: URL) {
        let backgroundSessionConfiguration = URLSessionConfiguration.background(withIdentifier: Self.identifier)
        
    }
}

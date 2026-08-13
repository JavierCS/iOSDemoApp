//
//  DownloaderViewModel.swift
//  iOSDemoApp
//
//  Created by Javier Cruz Santiago on 11/08/26.
//

import Combine
import SwiftUI

@MainActor
final class DownloaderViewModel: ObservableObject {
    @Published var folderTitle: String = "Downloader"
    @Published var items: [AppFile] = []
    @Published var rawUrl: String = ""
    @Published var showDownloadAlert: Bool = false
    @Published var newFolderName: String = ""
    @Published var showNewFolderAlert: Bool = false
    @Published var isLoading: Bool = false
    
    let downloader: Downloader
    let filesManager: AppFilesManager
    let location: URL
    
    init(filesManager: AppFilesManager = .init(), location: URL) {
        self.folderTitle = location.lastPathComponent
        self.downloader = Downloader()
        self.filesManager = filesManager
        self.location = location
    }
    
    func loadFolderContent() async {
        defer { isLoading = false }
        isLoading = true
        do {
            let content = try await filesManager.content(at: location)
            withAnimation {
                items = content
            }
        } catch {
            fatalError()
        }
    }
    
    func createFolder(named folderName: String) async {
        defer { isLoading = false }
        isLoading = true
        do {
            try await filesManager.createFolder(named: folderName, at: location)
            await loadFolderContent()
        } catch {
            fatalError()
        }
    }
    
    func downloadFile(at rawUrl: String) async {
        guard let url = URL(string: rawUrl) else { return }
        do {
            let downloadResult = try await downloader.downloadFile(at: url)
            try await filesManager.save(downloadResult.data, withName: downloadResult.response.suggestedFilename ?? Date().description(with: .current), in: location)
            await loadFolderContent()
        } catch {
            fatalError()
        }
    }
    
    func delete(_ file: AppFile) async {
        do {
            try await filesManager.delete([file], at: location)
            withAnimation {
                items.removeAll(where: { $0 == file })
            }
        } catch {
            fatalError()
        }
    }
}

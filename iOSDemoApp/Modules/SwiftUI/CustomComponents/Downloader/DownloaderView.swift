//
//  DownloaderView.swift
//  iOSDemoApp
//
//  Created by Javier Cruz Santiago on 10/08/26.
//

import SwiftUI

struct DownloaderView: View {
    @StateObject private var viewModel: DownloaderViewModel
    
    init(
        filesManager: AppFilesManager = .init(),
        location: URL = AppFilesManager.documentsRoot
    ) {
        _viewModel = StateObject(wrappedValue: .init(filesManager: filesManager, location: location))
    }
    
    var body: some View {
        content()
            .task {
                await viewModel.loadFolderContent()
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        Button {
                            viewModel.showNewFolderAlert.toggle()
                        } label: {
                            Label("Create a folder", systemImage: "folder.badge.plus")
                        }
                        Button {
                            viewModel.showDownloadAlert.toggle()
                        } label: {
                            Label("Download a file", systemImage: "square.and.arrow.down")
                        }
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .alert(
                "Download",
                isPresented: $viewModel.showDownloadAlert,
                actions: {
                    TextField("URL", text: $viewModel.rawUrl)
                    
                    Button(role: .confirm) {
                        Task {
                            await viewModel.downloadFile(at: viewModel.rawUrl)
                        }
                        print("Downloading...")
                    } label: {
                        Text("Download")
                    }
                    
                    Button(role: .cancel) {
                        print("Canceling...")
                    } label: {
                        Text("Cancel")
                    }
                },
                message: {
                    Text("Give me an url.")
                }
            )
            .alert(
                "New Folder",
                isPresented: $viewModel.showNewFolderAlert,
                actions: {
                    TextField("Folder Name", text: $viewModel.newFolderName)
                    
                    Button("Create") {
                        Task {
                            await viewModel.createFolder(named: viewModel.newFolderName)
                        }
                    }
                },
                message: {
                    Text("Give me a name for your new folder.")
                }
            )
            .navigationTitle(viewModel.folderTitle)
    }
    
    @ViewBuilder
    func content() -> some View {
        if viewModel.items.isEmpty {
            ZStack {
                Color(uiColor: .secondarySystemBackground)
                    .ignoresSafeArea()
                Text("No content...")
                    .foregroundStyle(.secondary)
            }
        } else {
            itemsList
        }
    }
    
    var itemsList: some View {
        List(viewModel.items) { item in
            NavigationLink {
                destination(for: item)
            } label: {
                Label(item.description, systemImage: item.sfSymbolName)
            }
            .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                Button(role: .destructive) {
                    Task {
                        await viewModel.delete(item)
                    }
                } label: {
                    Image(systemName: "trash")
                }
            }
        }
    }
    
    @ViewBuilder
    func destination(for file: AppFile) -> some View {
        switch file.type {
        case .folder:
            DownloaderView(filesManager: viewModel.filesManager, location: file.url)
        case .file:
            Text("\(file.description) preview")
        }
    }
}

#Preview {
    NavigationStack {
        DownloaderView()
    }
}

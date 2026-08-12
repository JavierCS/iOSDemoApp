//
//  AppFilesNavigatorView.swift
//  iOSDemoApp
//
//  Created by Javier Cruz Santiago on 10/08/26.
//

import SwiftUI

public struct AppFilesNavigatorView: View {
    @StateObject private var viewModel: AppFilesNavigatorViewModel
    
    public init(filesManager: AppFilesManager = .init()) {
        _viewModel = StateObject(wrappedValue: .init(filesManager))
    }
    
    public var body: some View {
        content()
            .task {
                await viewModel.loadItems()
            }
    }
    
    @ViewBuilder
    func content() -> some View {
        if viewModel.isLoading {
            ProgressView()
        } else {
            itemsList
        }
    }
    
    var itemsList: some View {
        List(viewModel.items) { fileItem in
            
        }
    }
}

#Preview {
    AppFilesNavigatorView()
}

//
//  AppFilesNavigatorViewModel.swift
//  iOSDemoApp
//
//  Created by Javier Cruz Santiago on 10/08/26.
//

import SwiftUI
import Combine

@MainActor
public final class AppFilesNavigatorViewModel: ObservableObject {
    @Published public var items: [AppFileType] = []
    @Published public var isLoading: Bool = false
    
    let filesManager: AppFilesManager
    
    public init(_ filesManager: AppFilesManager = .init()) {
        self.filesManager = filesManager
    }
    
    public func loadItems() async {
        
    }
}

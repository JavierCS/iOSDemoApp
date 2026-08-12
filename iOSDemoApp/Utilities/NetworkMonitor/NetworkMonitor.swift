//
//  NetworkMonitor.swift
//  iOSDemoApp
//
//  Created by Javier Cruz Santiago on 10/08/26.
//

import Combine
import Network

@MainActor
public final class NetworkMonitor: ObservableObject {
    private let monitor = NWPathMonitor()
    private let queue = DispatchQueue(label: "networkMonitor")
    
    @Published var isConnected: Bool = false
    @Published var connectionType: ConnectionType = .unknown
    
    public init() {
        monitor.pathUpdateHandler = { [weak self] path in
            guard let self = self else { return }
            DispatchQueue.main.async {
                self.isConnected = path.status == .satisfied
                self.connectionType = self.getConnectionType(path)
            }
        }
        monitor.start(queue: queue)
    }
    
    public func start() {
        monitor.start(queue: queue)
    }
    
    public func stop() {
        monitor.cancel()
    }
    
    private func getConnectionType(_ path: NWPath) -> ConnectionType {
        if path.usesInterfaceType(.wifi) { return .wifi }
        if path.usesInterfaceType(.cellular) { return .cellular }
        if path.usesInterfaceType(.wiredEthernet) { return .ethernet }
        return .unknown
    }
}

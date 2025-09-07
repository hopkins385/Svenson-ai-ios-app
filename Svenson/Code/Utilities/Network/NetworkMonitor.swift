//
//  NetworkMonitor.swift
//  Svenson
//
//  Created by Sven Stadhouders on 26.12.23.
//

import Foundation
import Network

class NetworkMonitor: ObservableObject {

    static let shared: NetworkMonitor = NetworkMonitor()
    
    private let networkMonitor = NWPathMonitor()
    private let workerQueue = DispatchQueue(label: "Monitor")
    var isReachable = false
    
    init() {
        networkMonitor.pathUpdateHandler = { path in
            self.isReachable = path.status == .satisfied
            Task {
                await MainActor.run {
                    self.objectWillChange.send()
                }
            }
        }
        networkMonitor.start(queue: workerQueue)
    }

    /*let monitor = NWPathMonitor()
    private var status: NWPath.Status = .requiresConnection
    var isReachable: Bool { status == .satisfied }

    func startMonitoring() {
        monitor.pathUpdateHandler = { path in
            self.status = path.status
        }

        let queue = DispatchQueue(label: "Monitor")
        monitor.start(queue: queue)
    }

    func stopMonitoring() {
        monitor.cancel()
    }*/

}

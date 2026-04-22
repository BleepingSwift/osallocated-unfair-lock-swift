import Foundation
import os

struct Cache: Sendable {
    private let storage = OSAllocatedUnfairLock<[String: Data]>(initialState: [:])

    func fetch(_ key: String) -> Data? {
        storage.withLock { $0[key] }
    }

    func store(_ value: Data, for key: String) {
        storage.withLock { $0[key] = value }
    }

    var count: Int {
        storage.withLock { $0.count }
    }
}
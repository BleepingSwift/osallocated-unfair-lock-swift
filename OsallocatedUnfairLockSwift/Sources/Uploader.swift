import os

final class Uploader: Sendable {
    private let lock = OSAllocatedUnfairLock()

    func flush() {
        lock.withLock {
            // Simulate flushing queued uploads
        }
    }
}
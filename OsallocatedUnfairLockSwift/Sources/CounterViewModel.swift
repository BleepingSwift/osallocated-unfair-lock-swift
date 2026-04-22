import Foundation
import os

@MainActor
final class CounterViewModel: ObservableObject {
    @Published var displayValue: Int = 0
    @Published var cacheCount: Int = 0
    @Published var lastFetchResult: String?
    @Published var uploaderStatus: String?

    private let counter = Counter()
    private let cache = Cache()
    private let uploader = Uploader()

    func incrementOnce() {
        counter.increment()
        displayValue = counter.value()
    }

    func stressTest() {
        let counter = self.counter
        Task.detached {
            await withTaskGroup(of: Void.self) { group in
                for _ in 0..<10 {
                    group.addTask {
                        for _ in 0..<100 {
                            counter.increment()
                        }
                    }
                }
            }
            let result = counter.value()
            await MainActor.run {
                self.displayValue = result
            }
        }
    }

    func reset() {
        counter.reset()
        displayValue = 0
    }

    func storeRandomCacheEntry() {
        let keys = ["hello", "world", "swift", "lock", "demo"]
        let key = keys.randomElement()!
        let data = Data(key.utf8)
        cache.store(data, for: key)
        cacheCount = cache.count
    }

    func fetchFromCache(key: String) {
        if let data = cache.fetch(key), let string = String(data: data, encoding: .utf8) {
            lastFetchResult = "Found: \"\(string)\""
        } else {
            lastFetchResult = "No entry for \"\(key)\""
        }
    }

    func flushUploader() {
        uploader.flush()
        uploaderStatus = "Flushed at \(Date.now.formatted(date: .omitted, time: .standard))"
    }
}
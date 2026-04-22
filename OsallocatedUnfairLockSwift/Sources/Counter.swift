import os

final class Counter: Sendable {
    private let state = OSAllocatedUnfairLock(initialState: 0)

    func increment() {
        state.withLock { $0 += 1 }
    }

    func value() -> Int {
        state.withLock { $0 }
    }

    func reset() {
        state.withLock { $0 = 0 }
    }
}
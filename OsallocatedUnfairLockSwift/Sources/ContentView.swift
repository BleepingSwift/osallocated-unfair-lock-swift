import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = CounterViewModel()

    var body: some View {
        NavigationStack {
            List {
                Section("Counter Demo") {
                    HStack {
                        Text("Count")
                        Spacer()
                        Text("\(viewModel.displayValue)")
                            .monospacedDigit()
                            .foregroundStyle(.secondary)
                    }

                    Button("Increment Once") {
                        viewModel.incrementOnce()
                    }

                    Button("Increment 1,000x from 10 Tasks") {
                        viewModel.stressTest()
                    }

                    Button("Reset") {
                        viewModel.reset()
                    }
                }

                Section("Cache Demo") {
                    HStack {
                        Text("Cached Items")
                        Spacer()
                        Text("\(viewModel.cacheCount)")
                            .monospacedDigit()
                            .foregroundStyle(.secondary)
                    }

                    Button("Store Random Entry") {
                        viewModel.storeRandomCacheEntry()
                    }

                    Button("Fetch \"hello\"") {
                        viewModel.fetchFromCache(key: "hello")
                    }

                    if let result = viewModel.lastFetchResult {
                        Text(result)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }

                Section("Uploader Demo") {
                    Button("Flush Uploader") {
                        viewModel.flushUploader()
                    }

                    if let status = viewModel.uploaderStatus {
                        Text(status)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("OSAllocatedUnfairLock")
        }
    }
}
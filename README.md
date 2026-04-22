# OsallocatedUnfairLockSwift

Sample code demonstrating OSAllocatedUnfairLock wraps os_unfair_lock with a closure-based API that makes it impossible to forget to unlock and keeps the lock's storage alive for as long as you need it..

> This project accompanies the article: [OSAllocatedUnfairLock: The Type-Safe Replacement for os_unfair_lock](https://bleepingswift.com/blog/osallocated-unfair-lock-swift)

## Requirements

- Xcode 26.2+
- iOS 26.0+
- Swift 6.0

## Getting Started

1. Clone this repository
2. Run `xcodegen generate` (requires [XcodeGen](https://github.com/yonaskolb/XcodeGen))
3. Open `OsallocatedUnfairLockSwift.xcodeproj`
4. Build and run

## What's Included

- **App.swift**: Source file
- **ContentView.swift**: Source file
- **CounterViewModel.swift**: Source file
- **Counter.swift**: Source file
- **Cache.swift**: Source file
- **Uploader.swift**: Source file

## Learn More

Read the full article at [BleepingSwift](https://bleepingswift.com/blog/osallocated-unfair-lock-swift) for detailed explanations and additional examples.

## License

MIT License - see [LICENSE](LICENSE) for details.

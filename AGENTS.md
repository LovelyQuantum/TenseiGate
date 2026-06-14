# Agent Context

TenseiGate is in its initial implementation stage. The current codebase is a
native macOS SwiftUI skeleton backed by local Swift Package modules.

## Hard Requirements

- Support Apple Silicon Macs only.
- Require macOS 15.0 or later.
- Develop with Xcode 26 or later and Swift 6 language mode.
- Prefer native SwiftUI/AppKit controls so macOS 26 can apply Liquid Glass by
  default.
- Keep macOS 26-only appearance APIs behind availability checks, with material
  fallbacks for macOS 15 through macOS 25.

## Project Layout

- `TenseiGate.xcodeproj` owns the app target, test target, signing defaults,
  and shared scheme.
- `TenseiGate/` contains the SwiftUI app shell and resources.
- `TenseiGateTests/` contains app-level XCTest coverage.
- `Packages/TenseiModules/` contains local Swift Package modules:
  - `TenseiCore`: domain models and import/library protocols.
  - `TenseiSystem`: platform capability detection.
  - `TenseiDesign`: SwiftUI appearance wrappers.
- `docs/ARCHITECTURE.md` records the current architecture.
- `ref/` is local reference material only.

## Validation

Use these commands after changes that affect code or project structure:

```sh
xcodebuild build -scheme TenseiGate -destination 'platform=macOS,arch=arm64'
xcodebuild test -scheme TenseiGate -destination 'platform=macOS,arch=arm64'
swift test --package-path Packages/TenseiModules
```

## Boundaries

- Do not copy implementation code, bundled assets, identifiers, or signing
  metadata from `ref/`.
- Do not add IPA files, decrypted apps, game assets, accounts, credentials,
  private keys, decryption keys, piracy sources, cheat workflows, exploit
  details, or bypass instructions.
- Keep the repository compatible with `AGPL-3.0-or-later`.
- Follow `.editorconfig` for basic formatting.

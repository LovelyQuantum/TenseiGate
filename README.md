# TenseiGate

[简体中文](README.zh-CN.md)

TenseiGate is a macOS-focused project for IPA processing and game
compatibility workflows. It is intended for interoperability, research,
preservation, and lawful migration of applications or games that a user is
already authorized to use.

This repository is in its initial setup stage. The current implementation is a
native macOS SwiftUI skeleton with local Swift Package modules for the domain,
platform, and design layers.

## System Requirements

- Apple Silicon Mac.
- macOS 15.0 or later.
- Xcode 26 or later for development with the macOS 26 SDK.

TenseiGate is intentionally built for `arm64` macOS only. macOS 26 and later
use the system Liquid Glass design language by default; macOS 15 through macOS
25 use compatible material fallbacks.

## Development

Open `TenseiGate.xcodeproj` in Xcode, or build from the command line:

```sh
xcodebuild build -scheme TenseiGate -destination 'platform=macOS,arch=arm64'
```

Run tests:

```sh
xcodebuild test -scheme TenseiGate -destination 'platform=macOS,arch=arm64'
swift test --package-path Packages/TenseiModules
```

See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for the project layout.

## Legal Boundary

TenseiGate does not provide, host, link to, request, or distribute IPA files,
decrypted applications, game assets, accounts, credentials, decryption keys, or
other third-party copyrighted content.

Users are solely responsible for the origin of any IPA file or application
bundle they process and for complying with applicable laws, platform terms,
game terms, and copyright rules.

See [DISCLAIMER.md](DISCLAIMER.md) before using or contributing to this
project.

## License

TenseiGate is licensed under the GNU Affero General Public License v3.0 or
later.

SPDX-License-Identifier: `AGPL-3.0-or-later`

Copyright (c) 2026 LovelyQuantum and TenseiGate contributors.

Commercial use is allowed. If you distribute modified versions or provide a
modified version over a network service, you must comply with the AGPL source
code obligations.

The root license applies only to original TenseiGate code and documentation.
Local reference material under `ref/`, if present, is excluded from this
repository and may be governed by separate third-party licenses.

## Contributing

Read [CONTRIBUTING.md](CONTRIBUTING.md) before opening issues or pull
requests. Use the provided issue forms and do not submit IPA files, decrypted
applications, copyrighted game assets, accounts, credentials, keys, piracy
sources, cheat workflows, or instructions for bypassing payments, anti-cheat
systems, platform terms, or online service restrictions.

Report security issues through [SECURITY.md](SECURITY.md).

Community participation is governed by
[CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).

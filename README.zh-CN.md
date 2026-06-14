# TenseiGate

[English](README.md)

TenseiGate 是一个面向 macOS 的 IPA 处理与游戏兼容工作流项目。项目目标是服务于互操作性研究、保存、迁移，以及用户已被授权使用的应用或游戏的合法使用场景。

本仓库目前处于初始化阶段。当前实现是一个原生 macOS SwiftUI 骨架，
并使用本地 Swift Package 划分领域层、平台层和设计层。

## 系统要求

- Apple Silicon Mac。
- macOS 15.0 或更高版本。
- 开发环境建议使用 Xcode 26 或更高版本，以获得 macOS 26 SDK。

TenseiGate 仅面向 `arm64` macOS 构建。macOS 26 及以上默认采用系统
Liquid Glass 设计语言；macOS 15 到 macOS 25 使用兼容的 material
fallback。

## 开发

可以用 Xcode 打开 `TenseiGate.xcodeproj`，也可以通过命令行构建：

```sh
xcodebuild build -scheme TenseiGate -destination 'platform=macOS,arch=arm64'
```

运行测试：

```sh
xcodebuild test -scheme TenseiGate -destination 'platform=macOS,arch=arm64'
swift test --package-path Packages/TenseiModules
```

项目结构见 [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)。

## 法律边界

TenseiGate 不提供、不托管、不链接、不索取、不分发 IPA 文件、已解密应用、游戏资源、账号、凭据、解密密钥或其他第三方受版权保护内容。

用户需要自行负责其处理的 IPA 文件或应用包来源，并自行遵守适用法律、平台条款、游戏条款、版权规则和服务规则。

使用或贡献本项目之前，请先阅读 [DISCLAIMER.zh-CN.md](DISCLAIMER.zh-CN.md)。

## 许可证

TenseiGate 使用 GNU Affero General Public License v3.0 or later 授权。

SPDX-License-Identifier: `AGPL-3.0-or-later`

Copyright (c) 2026 LovelyQuantum and TenseiGate contributors.

本项目允许商业使用。若你分发修改版本，或通过网络服务提供修改版本，则必须遵守 AGPL 对应源码开放义务。

根许可证只覆盖 TenseiGate 的原创代码和文档。本地 `ref/` 目录中的参考材料如果存在，不属于本仓库提交内容，也不会被根许可证重新授权；它们可能受各自第三方许可证约束。

## 贡献

提交 issue 或 pull request 前，请阅读 [CONTRIBUTING.zh-CN.md](CONTRIBUTING.zh-CN.md)。请使用仓库提供的 issue 表单。请勿提交 IPA 文件、已解密应用、受版权保护的游戏资源、账号、凭据、密钥、盗版来源、作弊流程，或绕过付款、反作弊系统、平台条款、在线服务限制的说明。

安全问题请按 [SECURITY.zh-CN.md](SECURITY.zh-CN.md) 处理。

社区参与需遵守 [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)。

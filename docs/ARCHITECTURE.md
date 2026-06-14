# TenseiGate 架构

TenseiGate 是一个面向 Apple Silicon Mac 的 IPA 处理与游戏兼容工作流
项目。当前仓库处于初始实现阶段，已经具备原生 SwiftUI app shell、
平台检测和基础领域模型；本文档描述目标架构，用于约束后续实现方向。

## 设计原则

- 仅支持 Apple Silicon Mac，最低 macOS 15.0。
- 使用 Xcode 26+ 和 Swift 6 language mode。
- 首版按 Developer ID 公证的非沙盒 macOS 管理工具设计，避免 Mac App
  Store sandbox 与 IPA 管理、应用包管理、清理扫描之间的能力冲突。
- 优先使用原生 SwiftUI/AppKit 控件。macOS 26-only appearance API 必须
  使用 availability check，macOS 15 到 macOS 25 使用 material fallback。
- 默认只处理用户已授权使用的本地包和本机数据，不提供 IPA、已解密应用、
  游戏资源、账号、凭据、密钥或第三方内容来源。
- 不规划 DRM、反作弊、越狱检测、访问控制、平台条款或在线服务限制的绕过
  能力。兼容层只覆盖合法包检查、配置、输入适配、权限预检和透明签名提示。

## 模块分层

当前 Swift Package 已包含 `TenseiCore`、`TenseiSystem` 和 `TenseiDesign`。
目标架构在此基础上扩展为以下职责边界：

- `TenseiCore`
  定义领域实体、状态机和协议，不依赖 AppKit/SwiftUI 视图层。

- `TenseiInspect`
  负责 IPA、app bundle、Info.plist、entitlements、Mach-O 元数据和隐私权限
  声明检查。检查结果只能描述事实和风险，不包含解密或绕过流程。

- `TenseiProfiles`
  管理游戏兼容档案、按键映射文件、本地导入导出、兼容性校验和版本迁移。

- `TenseiInput`
  负责输入设备抽象、按键映射、鼠标/手柄动作表达、内容坐标变换和映射验证。

- `TenseiRuntime`
  负责安装计划、启动计划、安装清单、卸载计划和文件系统操作编排。

- `TenseiSystem`
  负责平台能力检测，例如 Apple Silicon、macOS 版本、显示器能力和系统权限
  状态查询。

- `TenseiDesign`
  负责 SwiftUI appearance wrappers、Liquid Glass fallback 和通用界面组件。

App target 只组合这些模块并提供用户界面：应用库、导入检查、游戏详情、
运行配置、按键映射、权限诊断、卸载清理和设置。

## 核心领域实体

`AppIdentity` 描述导入对象的稳定身份：bundle identifier、显示名称、版本、
可执行文件、签名摘要、Info.plist 关键信息、entitlements 摘要和检查时间。

`InstallManifest` 是每次安装的事实记录。它记录 TenseiGate 创建、复制或修改的
路径，包括应用包、别名、配置文件、缓存目录、导出的诊断文件和可再生成产物。
卸载和孤儿文件审计必须优先依赖 manifest，而不是只依赖 bundle identifier
字符串匹配。

`CompatibilityProfile` 描述游戏或版本范围的兼容配置：显示策略、设备形态、
权限需求、输入能力、已知限制和 profile 版本。公开分享的 profile 不得包含
IPA、资源、账号、本机绝对路径或用户隐私数据。

`InputMap` 描述键盘、鼠标、触控板和手柄到触控动作的映射。它与具体显示器像素
解耦，使用内容区域坐标和变换策略表达交互目标。

`PermissionRequirement` 描述游戏需要的系统能力，例如 microphone、camera、
network、bluetooth 或 location。它区分包内声明、entitlement、系统授权状态
和 TenseiGate 能否引导用户处理。

`StorageArtifact` 描述可清理项目：来源、路径、大小、风险等级、是否可再生成、
是否默认选中、删除方式和发现依据。

`UninstallPlan` 是卸载前生成的可审计计划。它由 manifest 项和安全扫描项合并
而成，展示预计释放空间和所有将处理的路径，用户确认后才执行。

## 导入与运行流程

导入 IPA 时，TenseiGate 先执行只读检查：

1. 展开并识别 payload app。
2. 读取 Info.plist、bundle identifier、版本、显示名和隐私用途说明。
3. 检查可执行文件、架构、签名和 entitlements 摘要。
4. 生成 `AppIdentity` 和导入诊断。
5. 匹配本地 `CompatibilityProfile`，并标记是否需要迁移。

安装时，真实应用包默认放在：

```text
~/Library/Application Support/TenseiGate/Apps
```

Finder 友好的入口默认放在：

```text
~/Applications/TenseiGate
```

该目录只存放别名或轻量入口，不作为真实安装根目录。安装完成后必须写入
`InstallManifest`，后续升级、迁移、卸载和孤儿审计都以它为主要依据。

启动前执行 preflight：

- 当前 Mac 是否满足平台要求。
- 应用包和 manifest 是否一致。
- profile 是否匹配当前 bundle identifier 和版本。
- 权限声明、entitlements 和系统授权状态是否满足运行条件。
- 按键映射是否能应用到当前窗口、显示器和内容比例。

preflight 只能给出诊断和用户可理解的下一步，不应静默修改系统隐私数据库。

## 显示与按键映射

按键映射不保存绝对屏幕像素。TenseiGate 使用独立的 `Interaction Space`：

- 映射点使用相对游戏内容区的归一化坐标。
- 每个交互目标声明 anchor、region、aspect policy 和 safe-area policy。
- 运行时显式计算 `windowRect -> contentRect -> referenceCanvas -> touchPoint`
  的变换链。
- 同一个 `InputMap` 可以声明多个布局变体，例如 16:9、16:10、4:3、超宽、
  窗口模式和全屏模式。
- 第一次使用或显示条件明显变化时，提供轻量校准流程，让用户确认内容区、
  摇杆区和主要操作区。

输入层应优先使用 Apple Game Controller 框架能表达的键盘、鼠标和手柄抽象。
触控点击、摇杆、拖拽、滑动、鼠标视角等都应建模为动作原语，而不是散落在 UI
或安装流程中的特殊逻辑。

`InputMap` 的本地分享文件建议使用 `.tenseimap`。文件必须包含 schema 版本、
适用 bundle identifier 或 profile reference、显示变体、动作列表和兼容性摘要；
不得包含游戏资源截图、账号、本机绝对路径或第三方资产。

## 权限与游戏兼容档案

不同游戏、同一游戏的不同版本可能有不同权限需求和打包结构。TenseiGate 使用
`CompatibilityProfile` 将这些差异声明化：

- 支持的 bundle identifier 和版本范围。
- 需要的系统能力和用户可见说明。
- 显示、窗口、设备形态和输入能力建议。
- 已知风险、缺失声明、不可自动修复问题和用户操作指引。

以 microphone 为例，preflight 至少区分：

- 包内是否存在 `NSMicrophoneUsageDescription`。
- 签名和 entitlements 是否允许音频输入或麦克风使用。
- macOS 系统授权状态是否已允许。
- 当前问题是否能由用户在系统设置中处理。

TenseiGate 不直接修改 TCC 数据库，不提供私有权限重置流程。对于系统级权限记录，
界面只显示状态、影响和系统设置入口。

`CompatibilityProfile` 的本地分享文件建议使用 `.tenseiprofile`。首版只支持
本地导入导出和兼容性校验，不内置社区仓库。未来如果增加社区分发，必须先设计
审核、信任、滥用处理和版权边界。

## 卸载与清理

卸载是 TenseiGate 的一等工作流，不是安装流程的附属按钮。

用户进入卸载页时，TenseiGate 先完整扫描并生成 `UninstallPlan`。扫描来源包括：

- `InstallManifest` 记录的所有安装产物。
- TenseiGate 管理目录下与 app id、bundle id 或 manifest id 匹配的项目。
- 安全路径中的 bundle id 命名项目，例如 Containers、Caches、HTTPStorages、
  Saved Application State、Application Scripts 和 Preferences。

默认卸载行为：

- 展示预计释放空间和路径清单。
- 默认移动到废纸篓，使用 Finder/Trash 语义，保留可恢复性。
- 删除应用包、别名、可再生成缓存和运行产物。
- 默认保留 keymap、profile、可能的存档和用户明确创建的配置。
- 无法精确识别但体积很大的容器数据标记为“大数据待选”，不静默删除。

“完全清除”是卸载页中的高级选项，不是隐藏的全局偏好开关。用户可在完整扫描
结果中选择额外项目，例如 keymap、profile、本地设置、容器数据和大文件。执行前
必须二次确认，并继续默认移动到废纸篓。

TenseiGate 还应在应用库或设置中做库内自动审计，发现管理目录中的孤儿文件和
可释放空间。孤儿审计不能全盘深度搜索，避免过度权限、隐私风险和误判。

## 当前实现状态

当前仓库已具备：

- `TenseiGate.xcodeproj` app/test target 和共享 scheme。
- SwiftUI app shell：应用库、IPA sources、设置视图和平台 gate。
- `Packages/TenseiModules` 中的 `TenseiCore`、`TenseiSystem`、`TenseiDesign`。
- 基础类型：`AppRecord`、`IPAInspectionResult`、`IPAImporting`、
  `AppLibraryStore`、`PlatformSupport` 和 glass appearance wrapper。

尚未实现但由本文档约束的目标能力包括：

- IPA 深度检查和安装计划。
- 安装清单与真实安装目录布局。
- 兼容档案和按键映射 schema。
- 权限 preflight。
- 运行时输入适配。
- 卸载计划、空间估算、废纸篓执行和孤儿审计。

## 参考资料

- Apple: Running your iOS apps in macOS
  https://developer.apple.com/documentation/apple-silicon/running-your-ios-apps-in-macos
- Apple: Providing touch gesture equivalents using Touch Alternatives
  https://developer.apple.com/documentation/apple-silicon/providing-touch-gesture-equivalents-using-touch-alternatives
- Apple: Providing an edge-to-edge, full-screen experience in your iPad app running on a Mac
  https://developer.apple.com/documentation/apple-silicon/providing-an-edge-to-edge-full-screen-experience-in-your-ipad-app-running-on-a-mac
- Apple: Game Controller
  https://developer.apple.com/documentation/gamecontroller
- Apple: NSMicrophoneUsageDescription
  https://developer.apple.com/documentation/bundleresources/information-property-list/nsmicrophoneusagedescription
- Apple: App Sandbox
  https://developer.apple.com/documentation/security/app-sandbox
- Apple: Accessing files from the macOS App Sandbox
  https://developer.apple.com/documentation/security/accessing-files-from-the-macos-app-sandbox
- Apple: FileManager trashItem(at:resultingItemURL:)
  https://developer.apple.com/documentation/foundation/filemanager/trashitem(at:resultingitemurl:)
- Apple: NSWorkspace recycle(_:completionHandler:)
  https://developer.apple.com/documentation/appkit/nsworkspace/recycle(_:completionhandler:)

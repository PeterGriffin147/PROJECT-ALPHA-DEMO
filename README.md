# PROJECT_ALPHA — Demo Builds

Project Alpha 的可玩演示版本发布仓库。源码仓库为私有，这里只发布构建产物。

Playable demo builds for **Project Alpha** (Godot 4.7). The source repository is private; only build artifacts are published here.

## 下载 / Download

最新版本见 [Releases](../../releases) 页面。

See the [Releases](../../releases) page for the latest build.

| 版本 | 平台 | 文件 | 大小 |
|---|---|---|---|
| v0.1 (p0) | Windows x64 | `PROJECT_ALPHA_Demo_v0.1_Windows_p0.zip.part01` … `.part32` | 254.6 MB（32 个分卷） |

> 由于 GitHub 对单个文件有 100 MB 上限，254.6 MB 的压缩包按 8 MB 切片发布为 32 个分卷。
> GitHub enforces a 100 MB per-file limit, so the 254.6 MB archive is published as 32 parts of 8 MB.

## 安装 / Setup

### 1. 下载全部分卷 / Download every part

在 [Releases](../../releases) 页面把 `PROJECT_ALPHA_Demo_v0.1_Windows_p0.zip.part01` 到 `part32` **全部 32 个文件**下载到**同一个文件夹**。

Download **all 32 files**, `...zip.part01` through `...zip.part32`, into **one folder**.

### 2. 合并分卷 / Reassemble

从本仓库下载 [`join_parts.ps1`](join_parts.ps1)（推荐）或 [`join_parts.bat`](join_parts.bat)，放到同一个文件夹，然后：

Download [`join_parts.ps1`](join_parts.ps1) (recommended) or [`join_parts.bat`](join_parts.bat) from this repo into that same folder, then either:

```powershell
powershell -ExecutionPolicy Bypass -File .\join_parts.ps1
```

或直接双击 `join_parts.bat`。脚本会合并出 `PROJECT_ALPHA_Demo_v0.1_Windows_p0.zip` 并自动校验 SHA256。

Or double-click `join_parts.bat`. Either script produces `PROJECT_ALPHA_Demo_v0.1_Windows_p0.zip` and verifies its SHA256.

手动合并（等价命令，需按 part01→part32 顺序）：

Manual equivalent (order matters, part01 → part32):

```bat
copy /b PROJECT_ALPHA_Demo_v0.1_Windows_p0.zip.part01 + PROJECT_ALPHA_Demo_v0.1_Windows_p0.zip.part02 + ... + PROJECT_ALPHA_Demo_v0.1_Windows_p0.zip.part32 PROJECT_ALPHA_Demo_v0.1_Windows_p0.zip
```

### 3. 运行 / Run

1. 解压得到的 zip。压缩包内是单个自包含可执行文件 `PROJECT_ALPHA_Demo.exe`（游戏数据已嵌入，无需单独安装 Godot 运行时）。
2. 双击运行 `PROJECT_ALPHA_Demo.exe`。
3. 首次启动可能被 Windows SmartScreen 拦截（构建未签名），选择「更多信息 → 仍要运行」。

1. Unzip the archive. It contains a single self-contained `PROJECT_ALPHA_Demo.exe` with game data embedded; no separate Godot runtime is needed.
2. Run `PROJECT_ALPHA_Demo.exe`.
3. Windows SmartScreen may warn on first launch (unsigned build): choose *More info → Run anyway*.

## 校验 / Checksum

合并后的 zip（266,970,025 字节）应匹配：

The reassembled zip (266,970,025 bytes) must match:

```
SHA256  73C4971CC2F111A331ACD668C77CC821C108F2BF64B34F74F32EFB3B544E0005
```

任一分卷缺失或损坏都会导致校验失败，请重新下载对应分卷。
If a part is missing or corrupted the check fails — re-download the affected part.

## 说明 / Notes

- 这是早期预览构建（p0），内容与数值仍在调整中。
- 构建为未签名版本，仅供试玩与反馈。
- 分卷必须成套下载；单个分卷无法独立使用。
- Early preview build (p0); content and balancing are still in flux.
- Unsigned build, intended for playtesting and feedback only.
- Parts are only useful as a complete set.

## 反馈 / Feedback

请通过 [Issues](../../issues) 提交问题与建议。
Please use [Issues](../../issues) for bug reports and feedback.

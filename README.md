# 第0志愿

**序章 · 衡星优等高级中学**　｜　3D 校园探索 × 回合制卡牌战斗　｜　原名 PROJECT ALPHA

[**↓ 下载 Windows x64 试玩版 v0.7（372.13 MiB）**](https://github.com/PeterGriffin147/PROJECT-ALPHA-DEMO/releases/download/v0.7/PROJECT_ALPHA_Demo_v0.7_Windows_x64.zip)　·　[版本说明](https://github.com/PeterGriffin147/PROJECT-ALPHA-DEMO/releases/tag/v0.7)　·　[反馈问题](https://github.com/PeterGriffin147/PROJECT-ALPHA-DEMO/issues/new)

> 没想到任务的最后一步，居然要回到自己的母校……

九条 朔夜回到战火摧毁的校园。校门口还有机械守卫巡逻，办公室里倒着一块年级排名白板。沿着走廊寻找出路，读一读散落的档案，看看这所学校如何定义「优等」。

| 三层电梯 | 精英战 · 碾压者 |
| :---: | :---: |
| [![教学楼三层东侧电梯与独立井道](screenshots/floor3.png)](screenshots/floor3.png) | [![九条朔夜迎战双形态精英碾压者](screenshots/crusher.png)](screenshots/crusher.png) |

## v0.7 更新

- 教学楼三层开放，东北教室增设独立电梯井。调查茶水间、寻找禁闭室钥匙，循着石板上的箭头打开密室。
- 新增探索卡牌《水刃》、神器「磁铁」和精英机器人「碾压者」。它的两种形态分别拥有 200 点生命，累计损失 50 点生命后换形，换形当回合免疫后续伤害。
- 重绘开场和天台终幕的双人特写。探索时按 M 查看目标，按 Esc 查看药水。战斗中悬停药水和神器图标可查看效果。

## 开始试玩

1. 下载 **`PROJECT_ALPHA_Demo_v0.7_Windows_x64.zip`**。这是完整游戏，只有一个文件，无需合并分卷。
2. 右键点击压缩包，选择「全部解压」。请将 `第0志愿.exe` 和 `第0志愿.pck` 保留在同一目录。
3. 双击 **`第0志愿.exe`**，选择「开始新游戏」。无需安装 Godot。

**Windows x64 · Download & play** — [Download the full demo](https://github.com/PeterGriffin147/PROJECT-ALPHA-DEMO/releases/download/v0.7/PROJECT_ALPHA_Demo_v0.7_Windows_x64.zip), extract the entire archive with Windows Explorer, then run `第0志愿.exe`. Keep the matching `.pck` file next to it.

存档沿用原有目录。请将新版解压到新文件夹，避免混用不同版本的程序与资源包。

## 首次游玩

| 操作 | 键位 |
| --- | --- |
| 移动与冲刺 | `WASD` 移动，按住 `Shift` 冲刺 |
| 观察与寻路 | `Q` / `R` 旋转视角，`M` 查看地图 |
| 调查与对话 | `E` 调查，`E`、空格或鼠标左键推进对话 |
| 出牌与使用药水 | 左键选择卡牌或药水，再点击目标。右键取消选择 |
| 暂停与存档 | 探索时按 `Esc` 打开暂停菜单，可使用十个存档槽 |

**先看敌人头顶，再决定出牌。** 剑代表物理攻击，魔法书代表魔法攻击，盾牌代表即将获得的护甲。血条变成冰蓝色时，角色已经持有护甲，血条下的盾牌数字显示剩余值。想换个出牌顺序，可以点击「撤回」。

带有「探索」标签的卡牌在地图上也能派上用场。遇到封路的障碍时，靠近按 `E` 查看提示。

<details>
<summary>下载校验与故障反馈</summary>

v0.7 压缩包大小为 390,202,667 字节。可在下载目录打开 PowerShell，运行以下命令核对 SHA-256。

```powershell
Get-FileHash .\PROJECT_ALPHA_Demo_v0.7_Windows_x64.zip -Algorithm SHA256
```

```text
4209fa889da8f460f6d1c81842028e8a641d30a546dcb4f57ea35a5ee91c1403
```

遇到问题时，请在 [Issues](https://github.com/PeterGriffin147/PROJECT-ALPHA-DEMO/issues) 说明版本、所在场景、操作步骤及实际结果。运行日志位于 `%APPDATA%\Godot\app_userdata\PROJECT_ALPHA\logs\godot.log`，分享前请隐去个人信息。

</details>

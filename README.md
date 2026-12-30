# 第0志愿

**序章 · 衡星优等高级中学**　｜　3D 校园探索 × 回合制卡牌战斗

> 没想到任务的最后一步，居然要回到自己的母校……

[**↓ 下载 Windows x64 试玩版 v0.7.4（309.09 MiB）**](https://github.com/PeterGriffin147/PROJECT-ALPHA-DEMO/releases/download/v0.7.4/PROJECT_ALPHA_Demo_v0.7.4_Windows_x64.zip)　·　[更新内容与校验](https://github.com/PeterGriffin147/PROJECT-ALPHA-DEMO/releases/tag/v0.7.4)　·　[全部版本](https://github.com/PeterGriffin147/PROJECT-ALPHA-DEMO/releases)

完整解压到新文件夹，双击 `第0志愿.exe` 启动。请保留同目录的 `第0志愿.pck`，避免混用不同版本的文件。

## v0.8 预览

从午后的教室出发，跟随九条朔夜重返校园。主菜单、手牌、行动轴和战后奖励都换上了纸质界面。

| 主菜单 · 午后教室 | 教学楼二楼 · 预排「反制术式」与「打击」 |
| :---: | :---: |
| [![第0志愿 v0.8 标题画面](screenshots/v08-menu.png)](screenshots/v08-menu.png) | [![面对侦察无人机和机械守卫，查看行动轴与双方血条上的战损预览](screenshots/v08-timeline.png)](screenshots/v08-timeline.png) |

**先看行动轴，再结束回合。** 排好手牌后，可以从屏幕上方查看敌我出手顺序，在血条上查看预计战损。试着撤回一张牌，或调整同速行动的顺序，观察结果如何变化。

### 「居合」何时拔刀？

「居合」消耗 1 点能量，拔刀时攻击全体敌人。未纳刀时先以速度修正 +4 纳刀，物防、魔防各 +5，随后拔刀造成 12 物理和 12 魔法基础伤害。若出牌时已纳刀，或本回合先打出独立的「纳刀」，伤害提高到 14 物理和 14 魔法。

拔刀排在下一次会解除纳刀的己方攻击之前。如果没有这样的攻击，就等双方普通行动结束后拔刀。每次拔刀使本场力量和魔力各 +1，最多各 +3。

<details>
<summary>查看另外四张卡牌的调整</summary>

| 卡牌 | v0.8 效果 |
| --- | --- |
| 高速斩击 | 每段基础伤害为 5。 |
| 执念 | 消耗 1 点能量，获得 7 点基础护甲。此前打出的非固定行动速度修正 +3，移除保留手牌效果。 |
| 反制术式 | 攻击后，本场物防和魔防各 −3，可叠加。 |
| 刹那之间 | 下回合速度 −4，无法自然闪避，仍可用「见切」闪避。 |

</details>

## 操作指南

| 场景 | 操作 |
| --- | --- |
| 探索 | `WASD` 移动，`Shift` 切换奔跑，`E` 调查，`M` 打开地图，`Esc` 暂停或存档。 |
| 视角 | `F1` 正交俯视，`F2` 斜俯视透视，`F3` 第三人称，`Q` / `R` 旋转视角。 |
| 观景 | 在校门前主路、中庭等观景点停步，按住 `V` 或手柄 `R3` 仰看。 |
| 战斗 | 左键选牌和目标，右键取消，`Tab` 查看行动轴，`Ctrl` + `Z` 撤回最近一次出牌。 |
| 手柄 | Xbox 与 Nintendo Switch 均用 `A` 确认、`B` 取消。连按两次 `RB` / `R` 结束回合。完整键位见游戏内「操作说明」。 |

<details>
<summary>更多校园与战斗截图 · v0.7.3</summary>

[![九条朔夜在教学楼前一刀击中机械守卫，触发暴击](screenshots/critical.png)](screenshots/critical.png)

*首图用测试属性演示暴击效果。点击图片可查看原图。*

| 校南门 · 街道探索 | 序章 · 重返母校 |
| :---: | :---: |
| [![朔夜站在校南门外的斑马线旁](screenshots/street.png)](screenshots/street.png) | [![朔夜回到母校时的开场独白](screenshots/arrival.png)](screenshots/arrival.png) |

| 二楼 · 调查资料室 | 二楼 · 迎战双敌 |
| :---: | :---: |
| [![朔夜在资料室的书架旁寻找线索](screenshots/archive.png)](screenshots/archive.png) | [![朔夜在走廊里遭遇侦察无人机和机械守卫](screenshots/drone.png)](screenshots/drone.png) |

**更多画面**　[教学楼全景](screenshots/school.png) · [三楼外廊](screenshots/gallery.png) · [走廊起火](screenshots/floor3.png) · [快速战斗](screenshots/battle.png) · [迎战碾压者](screenshots/crusher.png)

</details>

## 存档与反馈

在探索时按 `Esc` 选择「保存进度」。Windows 存档位于 `%APPDATA%\Godot\app_userdata\PROJECT_ALPHA\saves`。

[反馈问题](https://github.com/PeterGriffin147/PROJECT-ALPHA-DEMO/issues/new) 时，请注明游戏版本、所在场景和触发步骤。遇到加载异常，可附上 `%APPDATA%\Godot\app_userdata\PROJECT_ALPHA\logs\godot.log` 中相关的报错片段，提交前请隐去个人信息。

# GAME_FORGE 进度

已完成 2 个开发迭代，连续 2 轮独立 Tester 全部通过。Round-0 为接管基线。

## 接管基线

1. 2026-11-30 · 最终 Mac 灰盒压缩包解压后通过 Chrome 自动化检查；折锋谷候选 Web 版五路线 30/30。见 [原验收](ACCEPTANCE.md)。
2. 2026-11-29 · 沉桥简报及四站叙事完成工程门禁并发布至原内部站点，数值升阶为独立灰盒；盲测待复验。见 [三切片记录](https://github.com/chriswu19870724-maker/choice-self-game-wiki/blob/main/docs/three-pillars-slices.md)。
3. 2026-11-29 · 首铸主动开始、落锤结果与派遣交接已经过工程验证。见 [首铸任务卡](https://github.com/chriswu19870724-maker/choice-self-game-wiki/blob/main/docs/task-cards/playtest-01-first-forge.md)。

## [round-0] Architect · 接管与拆单

- 在 [TASK_BOARD.md](TASK_BOARD.md) 中记录三项验收前置、现有模块契约与后续单维卡片；保留 Wiki 已批准范围，由主控依优先级派单。
- 核对 Wiki 的 GDD、TECH、ACCEPTANCE、三切片记录和新版阶段 0。工作副本含 `project.godot` 与 `export_presets.cfg`；`scenes/main.tscn` 引用 `scripts/forge_trial.gd`，当前工具清单无 Playwright MCP，项目目录无 `package.json`。
- 本次为架构接管记录。实际候选版本、门禁工具和测试映射待确认，Tester 结论与连续轮次计数仍为空。

## [round-0] Tester · GF-001 验收预检

- 对照会话工具、已注册 MCP、项目入口和 Wiki 验收口径。Playwright MCP 未暴露，项目目录启动命令因缺少 `package.json` 退出，仓库含 Godot Web 导出配置。
- 四类测试均记录为 BLOCKED、未执行。现有五路线报告只作历史基线。本轮没有修改玩法、安装工具或代用测试入口。复现命令和证据在 [TEST_REPORT.md](TEST_REPORT.md)。

## [round-0] 主控 · 确认项目验收环境

- 2026-11-30 用户确认按折锋谷现有入口与验收继续。批准现有 Godot Web 本地入口、已有 Playwright 直接驱动 Chrome及折锋谷四类测试映射。原四类预检记录保留；新基线须独立执行。

## [round-0] Tester · GF-001 折锋谷基线通过

- 使用批准的本机 Godot Web 候选包和已有 Playwright 驱动 Chrome。候选 PCK 与 Wiki pin 一致，相关源文件与当前工作副本逐项一致。
- 冒烟 10.009 秒，首个真实落锤结果为 4.069 秒。五路线 30/30、确认前披露 20/20。压力持续 64.565 秒完成 10 局。320 × 480 边界的超时、连按、回退、重铸及刷新通过。
- 本次为独立基线。没有修改游戏或重建制品，迭代计数仍为 0。结果、制品哈希、截图和日志路径见 [TEST_REPORT.md](TEST_REPORT.md)。

## [round-0] Balancer · GF-004 首次主动落锤体验评审

- 对照 GDD 的 10 秒体验承诺、TECH 的界面与状态边界和首铸代码，查看桌面、窄屏的浏览器首屏与落锤截图。桌面首屏说明为谁铸剑并停在 0 秒，突出「开始锻造」；第一次点击启动计时，第二次点击同一控件主动落锤。偏早截图同时展示落点、结果理由和「查看派遣简报」，下一步清楚。当前窗口为 6 秒中的 2.4–3.6 秒，基线实测覆盖动作可完成及偏早反馈，首轮命中难度与掌控感仍待玩家验证。
- 工程计时为从导航到可操作 2.934 秒，到有脚本输入的首个落锤结果 4.069 秒；这只能证明可在 10 秒内操作。历史 A/B 在旧版误以为计时自动开始，或没建立点击、结果和目标的联系。当前版本能否无提示读懂，以及愿不愿再铸，均待盲测，暂不判定整体可玩性达标。
- 320 × 480 的首屏只露出绿钮上沿，标签被下沿遮住；Tester 从滚动后成功操作。将唯一建议 GF-010 标为 P2，聚焦窄屏首铸主按钮的可见性。见[桌面首屏](../build/game-forge/round-0/supplement/smoke-ready.png)、[首次反馈](../build/game-forge/round-0/supplement/smoke-after-ten-seconds.png)、[窄屏首屏](../build/game-forge/round-0/supplement/boundary-initial-narrow.png)和[历史盲测](https://github.com/chriswu19870724-maker/choice-self-game-wiki/blob/main/docs/qa/original-demo-blind-playtest.md)。仅写入体验评审与建议，未改实现。

## [round-1] Dev-Sys · GF-010 窄屏首铸按钮

- 将既有的首铸卡片在不大于 360 × 500 的视口内收紧间距及边距，并把同一个操作按钮移至图例上方。宽屏和重铸恢复原有间距及顺序。只改 `scripts/forge_trial.gd` 中的布局及阶段切换后的布局恢复，时机判定、控件动作、文字、路线与结算沿用现有逻辑。
- 开发自测在 320 × 480 的无探针发行包和同源只读探针包上，无滚动真实点击「开始锻造」「落锤」，两次均在 (156, 425)。首屏及计时态均看得到完整按钮、计时及高亮窗口。恰好产生一次「偏早」结果，派遣入口保持可用。1280 × 800 首屏与已验收发行包截图逐字节一致。Chrome 158.0.8127.37 无页面、控制台或请求错误。Godot 原有 T2-08 67/67、T2-09 24/24。[窄屏首屏](../build/game-forge/round-1/dev/narrow-start.png) · [落锤按钮](../build/game-forge/round-1/dev/narrow-active.png) · [结果与下一步](../build/game-forge/round-1/dev/narrow-result.png) · [开发自测记录](../build/game-forge/round-1/dev/self-test.json)
- 工作副本根目录可用 `zsh build/game-forge/round-1/dev/rebuild-candidate.sh <未占用目录名>` 重建测试候选。Godot 4.7.2 原有 Web 发行导出和静态包脚本照常执行。由于已有临时模板压缩包不再存在，此次仅在临时目录以内恢复原已验证的无线程 Web 运行时文件。WASM、JS 和两个音频工作线程文件均与基线逐字节一致。[Godot Web 导出实现](https://github.com/godotengine/godot/blob/4.7.2-stable/platform/web/export/export_plugin.cpp)
- 发行候选 `/private/tmp/choice-self-pillars/gf010-final/www/release/`，PCK SHA-256 `ecba74a8a209d6e01c307634dc2e1f3043a1f25a26cbcf7539f20addb3c42b18`。同源 QA 探针为 `/private/tmp/choice-self-pillars/gf010-final/www/touch/`，PCK SHA-256 `843caf273fbbe55bdb383b0d49cdf02ac1b7a44564e82dca300253038837934d`。以上为开发自测，独立四类门禁待 Tester。

## [round-1] Tester · GF-010 独立验收通过

- 对核定候选实跑窄屏专项与四类门禁。320 × 480 不滚动，按钮与高亮同屏。两次真实点击同一位置，在 2.499 秒得到一次「命中」。桌面首屏候选与基线 PNG 逐字节相同。
- 10.011 秒冒烟零错误；五路线 30/30、风险披露 20/20；持续交互 61.605 秒完成 9 局；窄屏超时、连按、状态保留及刷新通过。
- Tester 仅新增验收记录和本轮证据。制品哈希、截图、控制台与输入日志见 [TEST_REPORT.md](TEST_REPORT.md)。

## [round-1] Balancer · GF-006 评估可派发

- 对照 GDD 的即时反馈承诺、TECH 的权威状态规则及三切片后续范围，核查 round-1 TEST_REPORT、CHANGELOG、首铸和重铸源码及截图。GF-010 的两次真实点击于同一位置完成，自动化在 2.499 秒命中；320 × 480 截图只在首屏显示停点和「本轮已落锤」，结果文字在下沿之外。桌面有完整解释，重铸结束保留同一轨道。旧版 B 曾未感知落锤结果，当前观察支持为动作补充近场视觉回执，尚需之后用新盲测验证掌控感及再铸意愿。[窄屏命中](../build/game-forge/round-1/qa/target/narrow-result.png) · [桌面偏早](../build/game-forge/round-1/qa/supplement/smoke-after-ten-seconds.png) · [重铸结束](../build/game-forge/round-1/qa/full/F01-end.png) · [历史盲测](https://github.com/chriswu19870724-maker/choice-self-game-wiki/blob/main/docs/qa/original-demo-blind-playtest.md)
- 建议 GF-006 **READY** 供主控派 Asset。官方 Kenney Particle Pack 已标明 CC0，具体贴图由 Asset 按看板的透明度、可读性与包内许可条件筛选。现有结算入口已区分真实落锤与未落锤超时，可复用该事实触发一次贴图显示。未安装依赖、未改实现，本次不增加迭代计数。[官方素材与许可](https://kenney.nl/assets/particle-pack) · [派发建议与验收](TASK_BOARD.md#gf-006-派发建议与专项门禁)

## [round-2] Asset · GF-006 火星素材来源

- Kenney 的官方 Particle Pack 下载包内 `License.txt` 标明 Particle Pack 1.1、Kenney Vleugels、CC0 1.0。将 `PNG (Transparent)/star_01.png` 原图挂载为 `assets/effects/forge-strike-spark.png`，以小尺寸呈现放射状火星。保留包内许可。官网 ZIP SHA-256 `b631d4b07f7002549fdcf155f01141ad482f79f3440e4e301eed49ce5f1d8958`。[官方素材](https://kenney.nl/assets/particle-pack) · [包内许可](../assets/effects/LICENSE-Kenney-Particle-Pack.txt)

## [round-2] Asset · GF-006 落锤视觉回执

- 沿用铸造与重铸的主动落锤事件，在轨道停点旁绘制一次金色火星，100 ms 后开始淡出，340 ms 内结束。当停点靠近右端时，火星放在左边。贴图在轨道上方显示，复用时机轨道原有绘制与输入设置。开始计时和超时无火星，进入出发简报、重试会清除残余表现。时机、按钮、布局、风险和结算规则沿用原实现。[Godot CanvasItem 文档](https://docs.godotengine.org/en/stable/classes/class_canvasitem.html#class-canvasitem-method-draw-texture-rect-region) · [Godot Tween 文档](https://docs.godotengine.org/en/stable/classes/class_tween.html)
- 开发者在 Chrome 158.0.8127.37 用 Playwright 实点。1280 × 800 覆盖偏早、重试后主动偏晚和失败后重铸，320 × 480 覆盖命中并连点三次。与淡出后截图对照，实际火星区域约 15–18 × 16–19 px，均位于轨道上沿之外，每次只有一条落锤判定。6 秒超时无火星，刷新后与首屏逐像素一致。无页面、控制台或额外请求错误。Godot 原有 T2-08 67/67、T2-09 24/24。[窄屏命中时的火星](../build/game-forge/round-2/dev/narrow-hit-rapid-clicks-spark.png) · [淡出后的停点](../build/game-forge/round-2/dev/narrow-hit-rapid-clicks-settled.png) · [桌面重铸](../build/game-forge/round-2/dev/desktop-reforge-spark.png) · [开发自测日志](../build/game-forge/round-2/dev/self-test.json)
- 最终候选 `/private/tmp/choice-self-pillars/gf006-v2/www/release/` 的 PCK SHA-256 是 `36447536996a7c8bb170a048e0513f855c6ba9f4c0bc43cf482921b63c2945d2`。同源只读 QA 探针为 `/private/tmp/choice-self-pillars/gf006-v2/www/touch/`，PCK SHA-256 `9a97eb562fde48a7cdebb8e39146c9f2b826a4aeeaa69f45f8d070a1803836a1`。素材原 PNG SHA-256 为 `3ba3999c944a0767677449412d306c1f230daa1743b31f929533cf77a22ecf5d`，包内保留许可正文，换行和行尾空白已整理。可用 `zsh build/game-forge/round-2/dev/rebuild-candidate.sh <未占用目录名>` 重建测试候选，继续使用原有 Godot Web 导出与打包流程。开发自测完成，独立四类门禁交 Tester。

## [round-2] Tester · GF-006 独立验收通过

- 对核定候选实跑专项与四类门禁。桌面和窄屏录得主动偏早、命中、偏晚及重铸火星，轨道内像素不变。开始、超时无火星，连点只触发一次，重试可再现。快速切页返回的 210.2 ms 帧已清除火星，39 ms 内发起刷新后回到初始截图，外部请求为 0。
- 冒烟 10.011 秒零错误；五路线 30/30、风险披露 20/20；持续交互 61.839 秒完成 4 局；窄屏超时、连按、状态保留及刷新通过。
- Tester 仅新增验收记录和本轮证据。制品哈希、截图、控制台与输入日志见 [TEST_REPORT.md](TEST_REPORT.md)。

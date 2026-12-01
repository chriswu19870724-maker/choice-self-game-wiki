# GAME_FORGE 进度

已完成 7 个开发迭代，连续 7 轮独立 Tester 全部通过。Round-0 为接管基线。

当前交付为 round-7 Mac 内部试玩候选。西山遗窑图纸现可解锁回火剑，回火剑影响试剑回报。最终包已独立实跑，正式上线待当前版玩家反馈及产品验收。

### Round-3 项目方试玩与发布判断

- 项目方试玩反馈为「跟之前的试玩版一样，没什么优化或者丰富细节，还是只是骨架而已」。这是一次项目方走查，独立玩家盲测结果仍待收集。
- 三轮通过项涵盖窄屏首铸、落锤回执和原有路线回归。当前原型仍以单次落锤、四站派遣、结算后重铸结束为主。数值升阶独立验证过，尚未与派遣回报相连。
- 完整版本上线判断为未达标。优先评审 GF-009，让材料、品质、派遣回报和升阶在同一可玩版本里形成一次领取后可再投入的循环。保留已通过的工程门禁作为回归基线。新循环的范围和验收以 [阶段 0 草案](idle-forge-stage-0.md)为依据，当前评估不增加开发轮次。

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

## [round-2] Balancer · GF-007 评估可派发

- 核对 GDD 的即时反馈承诺、TECH 的权威状态规则及三切片中短音效的独立验收范围。对照 round-2 TEST_REPORT、CHANGELOG 和发行包截图。火星在窄屏和重铸中可见，工程实测有首次落锤结果且四类门禁通过。约 18 px、340 ms 内结束的小火星依赖玩家仍注视轨道，短击声可独立提示这次主动落锤已经受理。旧版 B 没感知落锤结果是历史信号。现版声音是否提升掌控感仍待实测，且声音无法单独解释结果或验证重铸意愿。[窄屏火星](../build/game-forge/round-2/qa/target/narrow-hit-rapid-clicks-spark.png) · [淡出后画面](../build/game-forge/round-2/qa/target/narrow-hit-rapid-clicks-settled.png) · [历史盲测](https://github.com/chriswu19870724-maker/choice-self-game-wiki/blob/main/docs/qa/original-demo-blind-playtest.md)
- 建议 GF-007 **READY** 供主控派 Asset。Kenney 官方 Impact Sounds 已标明 CC0，具体短金属音由 Asset 核对原包后选定。现有结算入口已区分真实落锤和超时，Godot 原生单次播放可读该事实。Tester 应确认发行包实际可出声，并验证静音、音频不可用、连点及超时边界。仅更新这张卡的建议和证据，本次为体验评审。[看板专项门禁](TASK_BOARD.md#gf-007-派发建议与专项门禁)

## [round-3] Asset · GF-007 金属击声素材

- Kenney 官方原包自带的 `License.txt` 标明 Impact Sounds 1.0、Kenney、CC0 1.0。选用 `Audio/impactMetal_medium_001.ogg`，一条约 143 ms 的短金属碰击声。原 ZIP SHA-256 `029d734af1582474edf3a694d1b0cebc97c1c152f2f39fa34d4c2bafc5de77f8`。包内许可证随资源。[官方素材](https://kenney.nl/assets/impact-sounds) · [包内许可](../assets/audio/LICENSE-Kenney-Impact-Sounds.txt)

## [round-3] Asset · GF-007 落锤声开发自测（2026-12-01）

- Godot 的 Web Sample 和 Stream 两条原生试验路径均录得普通落锤声。挂起 Chrome 音频上下文，主动落锤，等 300 ms 后恢复，两条路径均延迟播放同一次碰击。Stream 复现实测峰值 0.344、可辨波形约 102 ms。最终方案沿用同一音源，Godot 原生走 `AudioStreamPlayer`。Web 现有 HTML 模板为这条音效使用标准 Web Audio，从 PCK 内唯一一份未改动的 Ogg 字节预解码，可信画布输入可恢复音频。落锤只在上下文已运行且音源已就绪时立即播放，恢复只改变音频状态，挂起期间的动作不排队。[原生 Stream 补播复现](../build/game-forge/round-3/dev/stream-prototype/self-test.json) · [Godot 播放器](https://docs.godotengine.org/en/stable/classes/class_audiostreamplayer.html) · [Web Audio 标准](https://webaudio.github.io/web-audio-api/#dom-baseaudiocontext-state)
- Chrome 158.0.8127.37 的最终混音输出实时录制为 WAV。桌面偏早连点、重试后主动偏晚、失败后重铸、窄屏命中、恢复后的新一次落锤，各录得一声相同波形。峰值均为 0.344888，高于 0.006 振幅的波形跨度为 72.94 ms。开始与六秒超时的录音均为零。挂起期间正常显示落锤结果，恢复后 448 ms 的录音为零。重试再落锤后正常出声并可继续派遣，刷新后无待播放音效。另以 Chrome `--mute-audio` 会话验证视觉反馈与派遣；该方式静音范围为测试浏览器进程。Godot T2-08 67/67、T2-09 24/24。[正常播放记录](../build/game-forge/round-3/dev/dedicated-v1/self-test.json) · [偏早录音](../build/game-forge/round-3/dev/dedicated-v1/desktop-early.wav) · [恢复静音录音](../build/game-forge/round-3/dev/dedicated-v1/desktop-resumed-silent.wav) · [恢复后新一锤的录音](../build/game-forge/round-3/dev/dedicated-v1/desktop-fresh-strike-after-resume.wav) · [静音场景](../build/game-forge/round-3/dev/dedicated-muted/muted-dispatch.png)
- 原文件 SHA-256 `e8a9eaba7c4d27422e4eeb3e6c7100d5d7dc0f83e005efc98c960adcc5265337`，以 `assets/audio/forge-strike.ogg.bin` 原字节随 Godot 导出。最终发行候选 `/private/tmp/choice-self-pillars/gf007-dedicated-v1/www/release/` PCK SHA-256 `41402e4065fc34f25cc3f8575cd8f2c990cba1704b14476d1a29ab63c8cd0597`，HTML SHA-256 `6dd9d33b2a7dbee7d84a2ab8954ea9a62bbae4fc80cd9843e037cdbe5dbe3a9f`。同源 `/touch/` 探针 PCK SHA-256 `6b3def74398022b95130dc74f830ae981674048090457ea9ea65acc6b1579d51`。用 `zsh build/game-forge/round-3/dev/rebuild-candidate.sh <未占用目录名>` 重建，运行 `node build/game-forge/round-3/dev/dedicated-v1/self-test.cjs` 复测。开发自测通过，交独立 Tester 验收。

## [round-3] Tester · GF-007 独立验收通过

- 用可信落锤输入对齐 Chrome 实际 PCM。偏早、命中、主动偏晚、重铸和恢复后的新落锤各一声，五段有效波形一致。开始、超时、从挂起恢复及刷新后的首次音频解锁均无补播。首次计时断言及原始证据仍保留。
- 在 Chrome 进程静音和专用 Web Audio 构造被拒的会话中，真实连按、有火星与文字的判定及派遣继续均通过。静音验证范围为隔离的浏览器进程，标签级未实测。
- 冒烟 10.012 秒零错误，五路线 30/30、风险披露 20/20，持续交互 64.275 秒完成 6 局，320 × 480 边界通过。Tester 仅新增验收记录和证据。制品哈希、截图、录音和日志见 [TEST_REPORT.md](TEST_REPORT.md)。

## [round-3] Balancer · GF-008 阻塞及整体体验评审

- 核对 GDD 的即时反馈和 10 秒体验承诺、TECH 的权威状态规则，逐项对照 round-3 TEST_REPORT、CHANGELOG、首铸与重铸结果截图及代码。真实落锤后标记已停在落锤时的位置，结果保持可读，首铸可立即派遣或主动重试；火星约 340 ms 内消失，独立验收已记录紧随真实输入的一次短击声。静音和音频不可用时仍有停点、火星及结果，派遣可继续。窄屏首屏仍可看到停点和「本轮已落锤」，详细结果在下沿之外。当前证据无法表明再加停顿能解决独立问题。GF-008 评审 **BLOCKED**，待同版本无引导试玩定位可复现的击打节奏问题。[窄屏落锤](../build/game-forge/round-3/qa/target-aligned/narrow-hit.png) · [重铸结果](../build/game-forge/round-3/qa/target-aligned/desktop-reforge.png) · [静音火星](../build/game-forge/round-3/qa/visual-degradation/browser-mute-spark-frame.png) · [静音派遣](../build/game-forge/round-3/qa/visual-degradation/browser-mute-blocked-dispatch.png)
- **暂未签署「可玩性达标」。** 四类工程门禁验证功能和可操作时间。当前候选还需无引导玩家行为及事后原话，填补三项观察。首局是否在前约 10 秒找到主动动作，能否说明时机与结果的关系并尝试调整；节点确认前能否复述四站累计规则及剑折断、阿禾轻伤返庄的代价；经历失败后是否主动进入并完成重铸、愿不愿再铸及理由。全程较安全时重铸记为未观察。旧 A/B 反馈用于定位观察点，保留其版本边界。仅补评审与证据，不计开发轮次。[既有盲测流程](https://github.com/chriswu19870724-maker/choice-self-game-wiki/blob/main/docs/qa/original-demo-blind-playtest.md) · [GF-008 重新评审条件](TASK_BOARD.md#gf-008-重新评审条件)

## [round-3] Dev-Sys · GF-011 Mac 盲测包交付准备

- 将已通过验收的 round-3 Web 候选原样包装成 `build/game-forge/折锋谷-round-3-Mac.zip`。解压说明只写双击启动器和 Python 3 要求。沿用已有 Mac 启动器，包内保留三份许可及 12 个原样发行文件，未包含 QA 探针。ZIP SHA-256 `4158eba34497dfa9a86cbcba47da86152fa9b2856a692bae39c0598a289b7852`。PCK `41402e4065fc34f25cc3f8575cd8f2c990cba1704b14476d1a29ab63c8cd0597`、HTML `6dd9d33b2a7dbee7d84a2ab8954ea9a62bbae4fc80cd9843e037cdbe5dbe3a9f`，均与 round-3 验收候选一致。[逐文件校验](../build/game-forge/round-3/package-dev/manifest.json)
- 最终 ZIP 完整性校验通过，用 macOS `ditto` 实际解压，启动器权限 0755，12 个发行文件逐个复核。执行解压后的启动器，以 Chrome 158.0.8127.37 打开本机地址，游戏首屏正常渲染、关键文件均为 200，控制台、页面与请求均无错误。自测由 Playwright 打开浏览器，独立验收再走用户实际入口。[首屏](../build/game-forge/round-3/package-dev/extracted-start.png) · [浏览器日志](../build/game-forge/round-3/package-dev/smoke.json)
- 此项为交付准备，未改游戏源码，未部署，不增加开发轮次。候选交独立 Tester 从最终 ZIP 验收。

## [round-3] Tester · GF-011 最终 Mac 试玩包独立验收通过

- 使用 macOS ditto 从最终 ZIP 新解压，校验 ZIP SHA-256、启动器 0755 权限、只含启动说明的 README 及 12 个同字节发行文件。包内无 QA 探针。
- 实际执行解压后的启动器，隔离 Chrome 验证首屏 3.536 秒可操作，观察 10.011 秒零错误，关键文件 HTTP 均为 200。实点 F01，完成失败、重铸结束并刷新，初始画面恢复。
- 测试使用 `--no-open` 交由 Playwright 打开浏览器，默认浏览器唤起未单独实测。仅验证最终包装并保留证据，游戏迭代数维持。逐文件哈希、截图和日志见 [TEST_REPORT.md](TEST_REPORT.md)。

## [round-4] Architect · GF-009 新版最小闭环规格

- 读近三条进度、原 GDD 和 TECH、新版阶段 0、旧版主场景与升阶灰盒，核对会话边界和旧版入口。把首张可玩闭环卡 GF-012 标为待派，另拆三段任务链、信件、三步铸造及出炉表现。详见[规格](GF-009.md)和[看板](TASK_BOARD.md)。
- 手算覆盖采矿再铸、偏早试剑升阶、命中试剑多得矿料。验收要求两条路线在 180 秒内完成再投入，另查超时、连按、重复领取、刷新隔离、真实 Web 中文截图和原五路线。旧版照常经菜单固定入口加载。
- 本次完成规格和手算自检，未变更运行代码或制品。首张实现卡尚待执行及独立 Tester 验收。

## [round-4] 主控 · GF-012 派单

- 采矿带回 4 矿料，试剑提供 2–3 矿料和一个锻法，用途有明确取舍。第一次再投入即完成首轮验收，会话允许继续派遣；精钢剑每件只可升级一次。实施依据见 [GF-009](GF-009.md)。

## [round-4] Dev-GP · GF-012 新版山庄最小闭环

- [主菜单](../scenes/game_menu.tscn)接通「新版山庄」和「折锋谷 · 原版试玩」。[新版场景](../scenes/workshop.tscn)的唯一会话状态由 [workshop.gd](../scripts/workshop.gd) 管理。入炉扣料、主动落锤、出发预告、15 秒任务、一次领取、再次铸造或升阶及后续派遣按 GF-009 实现。暂选任务和确认快照分开，预告与结算共用一份规则表。退出新版、刷新后重新进入均恢复 2 矿料和空装备。原折锋谷的脚本、主场景、HTML 模板与原字体逐字节一致。
- 按已批准的内部字体方案为新版裁剪独立 222 码点、62,036 字节的小字库，旧版字库保持原样。菜单、两条预告、归来、再投入均实拍核对中文字符。原 OTF 为 Noto Sans CJK SC 2.004，带 [新版字体许可](../assets/fonts/LICENSE-Workshop-Demo-Noto-CJK.txt)；无运行时字库请求。开发初测在 320 × 480 复现「领取」第二击落到重新布局后的任务按钮。已在新版内过滤重复按压，并在最终候选重新实测。[浏览器输入 API](https://docs.godotengine.org/en/stable/classes/class_inputeventmousebutton.html)
- 最终发行候选用 Chrome 158.0.8127.37 实点三条路线，均观察到约 15.1 秒返程及零浏览器错误。320 × 480 采矿从菜单到换剑为 25.06 秒，先走完超时、免费重新计时，再命中得到 10 剑况，领取后 4 矿料，花 2 再铸出 8 剑况。桌面偏早试剑为 17.33 秒，领取 2 矿料、1 锻法后升成 12 剑况精钢剑。命中试剑为 20.02 秒，确认前预告 3 矿料、1 锻法，领取后升成 14 剑况精钢剑并剩 1 矿料。两条试剑重复点升阶无额外扣料。三条均再派遣、返回主菜单、重进检查初始、刷新后进入原折锋谷，原路线保持未确认。原生 T2-08 67/67、T2-09 24/24。完整原五路线及四类门禁交独立 Tester。[输入与账面证据](../build/game-forge/round-4/dev/final-v2/self-test.json) · [菜单](../build/game-forge/round-4/dev/final-v2/mining-menu.png) · [采矿预告](../build/game-forge/round-4/dev/final-v2/mining-preview.png) · [归来待领取](../build/game-forge/round-4/dev/final-v2/mining-returned.png) · [试剑命中预告](../build/game-forge/round-4/dev/final-v2/hit-trial-preview.png) · [精钢剑](../build/game-forge/round-4/dev/final-v2/hit-trial-reinvested.png)
- 发行目录为 `/private/tmp/choice-self-pillars/gf012-final-v2/www/release/`，PCK `88e297b80232337f1b452b362b2437d1ad88aa5d913859942cec2481d99ae5fc`，HTML `5b7a9b794f6fd2cd5b3b1102e59f861169f967e473d7ebdcea4f562c9d1d0c64`。同源只读探针目录 `www/touch/`，PCK `58f75ac255443fd8ef186f2ce18a6a2b2366663f4a18393273c1f5897dfe05e9`，发行包无 `window.__qa`。对上述 `www` 目录启动仅本机地址的 HTTP 服务，打开 `release/`。根目录运行 `zsh build/game-forge/round-4/dev/rebuild-candidate.sh <未占用目录名>` 可按既有 Godot 导出与压缩方式重建。自测命令为 `node build/game-forge/round-4/dev/self-test.cjs <www地址> <证据目录>`。未部署，未提交。

## [round-4] Tester · GF-012 独立验收通过

- 发行候选按三条手算路径实点，从菜单到首次实际再投入分别为 31.953、19.446、22.017 秒，均以实测 15.030–15.093 秒等待换取对应回报。窄屏中文、禁止提前领取、连按仅一次、再铸超时保留旧剑、精钢剑重获升阶资源仍不能再升、继续派遣、刷新及原版隔离均通过。
- 原版四类门禁维持。10.012 秒冒烟零错误；五路线 30/30 与 20/20 风险披露；65.202 秒持续交互完成 7 局；窄屏边界通过。原版桌面与窄屏首屏 PNG 与 round-3 逐字节一致。
- Tester 仅新增验收记录和证据。制品哈希、截图、输入与数值时序见 [TEST_REPORT.md](TEST_REPORT.md)。

## [round-5] 主控 · GF-013 派单

- 先交付三段可玩的西山遗窑剧情。每封阿禾短报由当前已确认任务的实际回报生成，领取才推进下一段。规格见 [GF-013](GF-009.md#gf-013--西山遗窑任务链)。

## [round-5] Dev-GP · GF-013 西山遗窑三段任务链

- [山庄脚本](../scripts/workshop.gd)沿用既有选任务、确认、在途和领取阶段。首次再投入后显示「西山遗窑 0/3」与当前段，普通采矿和试剑继续可选。三段的出发缘由、携剑、回报和约 10 秒用时在确认前可见，归来显示各自的阿禾短报。确认锁定当前段和回报，领取才执行入账并推进。第三段领取后显示「西山遗窑 3/3 · 回火图纸已收藏」。图纸收藏直接由链进度判定，离开或刷新回初始会话。
- 最终发行包用 Chrome 158.0.8127.37 在桌面及 320 × 480 两次实点整条链。每段实测 10.05–10.16 秒。首次再投入前无入口，取消预告、在途和归来未领均保持进度与资源。逐段连点确认和领取仍各发生一次。矿料 2 → 4、锻法 0 → 1、图纸仅在 3/3 时入手；后续普通试剑仍预告 15 秒和原回报。返回重进及刷新重进均清空。两次浏览器测试均零错误。窄屏迅速取消又在同一位置重开时，旧有双击防护仍生效，测试用分开的正常点击复核通过。[账户与输入证据](../build/game-forge/round-5/dev/final-v1-rerun/self-test.json) · [窄屏阿禾短报](../build/game-forge/round-5/dev/final-v1-rerun/narrow-report-1.png) · [桌面最后短报](../build/game-forge/round-5/dev/final-v1-rerun/desktop-report-3.png) · [窄屏图纸收藏](../build/game-forge/round-5/dev/final-v1-rerun/narrow-collected.png)
- 仅新版内部 Noto Sans CJK SC 字库扩至 302 码点、94,012 字节，现有 OFL 许可随包。实拍各段中文预告及短报。原折锋谷脚本、场景、字体及 HTML 模板逐字节一致。原生 T2-08 67/67、T2-09 24/24。普通路线完整回归、原五路线和四类门禁交独立 Tester。
- 最终发行 `/private/tmp/choice-self-pillars/gf013-final-v1/www/release/`，PCK `d1af2f3a503029d48b4b9f95e1ce18dbaa79939495432e7a9cc4dfa4fb9a23e8`，HTML `f55ad7383153955ed614c6f7868e607dd83b7e73b5ae84bf4026d01390db672f`。同源只读探针 `www/touch/`，PCK `8d84d3d203cce3d75e1f31be21585b6e1ebc1cc53336ebcd77d05cd2d5e6ecc7`，新增字段 `chain_steps_claimed` 和 `has_temper_blueprint`，发行包无 `window.__qa`。在现有本机服务打开 `http://127.0.0.1:8767/gf013-final-v1/www/release/`。根目录运行 `zsh build/game-forge/round-5/dev/rebuild-candidate.sh <未占用目录名>` 重建，运行 `node build/game-forge/round-5/dev/self-test.cjs <www地址> <证据目录>` 复测。未部署，未提交。

## [round-5] Tester · GF-013 独立验收通过

- 桌面及 320 × 480 实跑三段，各段等待 10.065–10.211 秒。解锁时点、确认前披露、双击只一次、在途和归来未领不推进、短报与订单一致、图纸仅第三段领取后收藏均通过。桌面链后试剑继续以 15 秒结算，进度仍为 3/3；刷新和菜单退出均清空。
- 新版 GF-012 三条手算路径均通过，首循环为 31.859、19.149、20.824 秒。旧版四类门禁均通过，五路线 30/30、风险披露 20/20，10.011 秒冒烟零错误、持续交互 68.697 秒完成 7 局。
- Tester 仅新增验收记录及本轮证据。制品哈希、截图、操作日志和状态快照见 [TEST_REPORT.md](TEST_REPORT.md)。

## [round-6] 主控 · GF-015 派单

- 新版独立实现入炉、锻打、淬火。落锤锁定时机，淬火才交付剑，每步给炉台表现。继续回归山庄的实收和再投入、西山遗窑及原折锋谷。见 [GF-015](GF-009.md#gf-015--新版铸造台三步)。

## [round-6] Dev-GP · GF-015 新版铸造台三步

- [山庄脚本](../scripts/workshop.gd)为首铸、再铸共用三步。入炉扣料一次并开始原来的 6 秒轨道；锻打锁定 `pending_grade` 和停点，等待主动淬火时保留装备槽并隐藏派遣；淬火按已锁定品质提交一次，恢复原来的后续动作。命中区、8/10 剑况、普通任务和西山规则沿用已验收版本。
- 三步区域用 Godot 原生绘制炉膛、亮剑坯、锻打火星和淬火白汽。火星 0.36 秒、白汽 0.46 秒，只影响绘制。粗制、淬亮保留不同剑样、色调与名称，冷却过程中动作可用。新版 OFL 字库补至 311 码点、97,848 字节，无运行时字体请求。原折锋谷脚本、场景、字库、HTML 模板逐字节一致。原生 T2-08 67/67、T2-09 24/24。
- 最终发行候选用 Chrome 158.0.8127.37 在桌面实跑粗制首铸和淬亮再铸，在 320 × 480 实跑淬亮首铸和粗制再铸。每步连点均仅一次，锻打后停点不动、无出剑日志、旧剑保持、不可派遣。桌面再铸超时保留旧剑和已付矿料，免费重计时后淬火换剑。两种品质均在淬火后才入槽，随后实际派遣、领取或重新进入。控制台与请求零错误。[操作与状态日志](../build/game-forge/round-6/dev/final-v2/self-test.json) · [入炉加热](../build/game-forge/round-6/dev/final-v2/narrow-first-heating.png) · [窄屏锻打火星](../build/game-forge/round-6/dev/final-v2/narrow-first-spark.png) · [窄屏淬火白汽](../build/game-forge/round-6/dev/final-v2/narrow-first-steam.png) · [桌面粗制铁剑](../build/game-forge/round-6/dev/final-v2/desktop-first-output.png)
- 发行目录 `/private/tmp/choice-self-pillars/gf015-final-v2/www/release/`，PCK `fae5a5e547052901116f3a3d582be5d396d04a0221700b7c30aa5eec6053d900`，HTML `37759403ca20735b7817414f9dbfab96518521836281bd3445b37cc55b3953b0`。同源只读探针 `www/touch/`，PCK `f5a9b2f59f30f3960af7c5c3373c65f725de3f73d628fa66efe8cfe865a38526`。探针保留既有字段，增 `pending_grade`、`forge_bench_stage`、`forge_effect_left`，等待淬火的 `phase` 为 6。发行包无 `window.__qa`。本机入口 `http://127.0.0.1:8768/gf015-final-v2/www/release/`，根目录可用 `zsh build/game-forge/round-6/dev/rebuild-candidate.sh <未占用目录名>` 重建。
- 专项复测使用 `node build/game-forge/round-6/dev/self-test.cjs <www地址> <证据目录>`。新版既有回归脚本另存为同目录 `gf012-regression.cjs` 与 `gf013-regression.cjs`，参数相同，先创建独立证据目录。两脚本已在原有每次落锤后补上主动淬火，待独立复跑。原折锋谷从原菜单进入，沿用 round-5 四类门禁和五路线脚本。未提交，未部署。

## [round-6] Tester · GF-015 独立验收通过

- 桌面和 320 × 480 实跑三步首铸和再铸，入炉一次扣料、锻打锁仓、淬火才入槽、双击不穿透。超时保留旧剑和已付矿料，免费重计时。实际帧确认炉火、火星、白汽和两种品质。可信点击实测淬火后 309.2 ms 可进入采矿预告，首次取证失败仍保留。
- GF-012 三条首循环 34.900、21.491、24.127 秒，GF-013 三段任务、图纸和清空通过。原版四类均通过，五路线 30/30、风险披露 20/20、10.010 秒零错误、持续交互 73.362 秒完成 7 局。
- Tester 仅新增验收记录及本轮证据。制品哈希、截图、可信输入及状态快照见 [TEST_REPORT.md](TEST_REPORT.md)。

## [round-6] Dev-Sys · GF-017 新版山庄 Mac 试玩包交付准备

- 将已通过验收的 Web 发行原样包装成 `build/game-forge/铸剑山庄-round-6-Mac.zip`。包内 13 个发行文件含四份许可，逐文件与原发行字节一致。沿用权限 0755 的 Mac 启动器，中文 README 仅写解压、双击和 Python 3 要求。包内无 QA 探针。ZIP SHA-256 `edecd408aecf1724a54ff394c15cb61d3ceca2b61f0f70cfdced5aa1985a73c8`，PCK `fae5a5e547052901116f3a3d582be5d396d04a0221700b7c30aa5eec6053d900`、HTML `37759403ca20735b7817414f9dbfab96518521836281bd3445b37cc55b3953b0`。[逐文件校验](../build/game-forge/round-6/package-dev/manifest.json)
- 最终 ZIP 完整性校验通过，用 macOS `ditto` 实际解压，复核启动器权限和 13 个文件的哈希。执行解压后的启动器，以 Chrome 158.0.8127.37 打开本机地址，关键资源 HTTP 均为 200。实点「新版山庄」进入初始 2 矿料的场景，浏览器零错误。开发自测由 Playwright 打开 Chrome，默认浏览器唤起没有单独测试。[主菜单](../build/game-forge/round-6/package-dev/extracted-start.png) · [新版山庄入口结果](../build/game-forge/round-6/package-dev/extracted-workshop.png) · [浏览器日志](../build/game-forge/round-6/package-dev/smoke.json)
- 此项为交付准备，未改游戏源码，未重导出 Web，未部署，不增加开发轮次。候选交独立 Tester 从最终 ZIP 验收。

## [round-6] Tester · GF-017 最终 Mac 试玩包独立验收通过

- 使用 macOS ditto 从最终 ZIP 新解压，校验 SHA-256、0755 启动器、仅含启动说明的 README 及 13 个同字节发行文件。包内无 QA 探针。
- 实际执行包内启动器，隔离 Chrome 验证菜单 3.397 秒可操作，观察 10.012 秒零错误，关键文件 HTTP 均为 200。实点三步铸造、15.155 秒试剑、领取、升阶及继续派遣，刷新后会话恢复初始。
- 用 `--no-open` 交由 Playwright 打开 Chrome。默认浏览器唤起及 Finder 双击未单独实测。无游戏改动和新增开发轮次。哈希、截图与时序见 [TEST_REPORT.md](TEST_REPORT.md)。

## [round-6] Balancer · 阶段体验评审

- round-3 项目方体验认为版本仍是骨架。round-6 已有工程证据支持明确的可交付差异。玩家可主动入炉、锻打、淬火，选采矿或试剑，领取实际回报后再铸或升阶，随后玩西山三段并收藏图纸。三条首循环实测 21.491–34.900 秒。最终 Mac 包独立解压，经包内启动器在 Chrome 跑通首轮升阶和继续派遣，原版五路通过。项目方原反馈仅用于定位变化，当前版尚无同口径的玩家体验结论。[窄屏淬火](../build/game-forge/round-6/qa/frames/narrow-steam.png) · [最终包升阶](../build/game-forge/round-6/package-qa/package-reinvested.png)
- GF-016 的最小工程目标已具备。两个窄屏出炉画面同时用不同剑名、8/10 剑况及不同色调区分品质，视觉即可读取。当前只有两种确定性结果，共用白汽；正式分级揭晓、随机掉率和玩家是否能一眼记住仍无结论。建议在同版无引导试玩中记录实际看漏或混淆，再决定是否派独立揭晓切片。[淬亮 10](../build/game-forge/round-6/qa/target/narrow-first-output.png) · [粗制 8](../build/game-forge/round-6/qa/target/narrow-reforge-output.png)
- 仅建议一项优先产品门槛。将西山第三段实际获得的回火图纸用于解锁一张可铸配方，核验领取前后入口、真实投入与可辨识出炉，使玩家知道收藏之后能做什么。本版图纸只收藏且离开或刷新清空。当前可签内部试玩工程交付，正式上线暂未签署，仍需当前版无引导玩家证据、下一目标有用途和最终发行范围验证。评审写入看板，未改实现或迭代数。[图纸已收藏](../build/game-forge/round-6/qa/gf013/narrow-collected.png) · [阶段体验门槛](TASK_BOARD.md#round-6-阶段体验门槛)

## [round-7] 主控 · GF-018 派单

- 回火图纸增加一次明确用途。沿用已有资源和三步铸造，给回火剑不同剑况和可预告的试剑回报。验收先验锁定，再验支付、出炉与实际回报。规格见 [GF-018](GF-009.md#gf-018--回火配方)。

## [round-7] Dev-GP · GF-018 回火图纸配方

- 西山遗窑第三段领取后解锁回火配方，提供 3 矿料和 1 锻法的价格、11／13 剑况及试剑额外回报预告。配方数据共用入炉、锻打和淬火流程。已付配方在超时及重计时期间锁定，淬火才替换旧剑。回火两种成品使用紫色系展示，普通精钢升阶只适用于两种普通铁剑。带回火品试剑实际领取 4 矿料、1 锻法。
- Chrome 158.0.8127.37 桌面和 320 × 480 最终发行包均实点三段和回火。第三段归来未领时按钮不存在，领取后可见。入炉双击仅扣一次，桌面超时重计时不扣并获得淬亮回火剑 13，窄屏获得回火剑 11。待淬火保留旧剑，实领试剑后库存由 1 矿料、0 锻法变为 5 矿料、1 锻法。资源不足提示、回火成品不可普通升阶、返回菜单及刷新重新锁定均通过。两个浏览器场景零错误，原生 T2-08 67/67、T2-09 24/24。[回火解锁](../build/game-forge/round-7/dev/final-v1/desktop-collected.png) · [窄屏回火成品](../build/game-forge/round-7/dev/final-v1/narrow-tempered-outcome.png) · [桌面试剑预告](../build/game-forge/round-7/dev/final-v1/desktop-tempered-trial-preview.png) · [复测记录](../build/game-forge/round-7/dev/final-v1/self-test.json)
- 只改 `scripts/workshop.gd` 与现有新版 Noto Sans CJK SC 字库（316 码点、100,108 字节，现有 OFL 许可随包）。原折锋谷脚本与场景、HTML 模板逐字节一致。服务入口为 `http://127.0.0.1:8769/gf018-final-v1/www/release/`，PCK `7e656dd491dd573ba4ef19aaaecba655ab51c1131d2f17e7db827df30102ff28`，HTML `00bc167d2d1a66571eb41f5025af1e707f0dfa94803358f5bc684e7359141846`。同源只读探针 `/touch/` PCK `939c225cb87f305aeee61934a2f5f098a04fc71daba3245e2998863c564b507b`，新增 `workshop.paid_recipe`（0 无、1 铁剑、2 回火），回火剑品级 4、5，旧编号保留。发行包没有 `window.__qa`。开发复测 `node build/game-forge/round-7/dev/self-test.cjs <www地址> <证据目录>`，重建 `zsh build/game-forge/round-7/dev/rebuild-candidate.sh <未占用目录名>`。开发自测通过，交独立 Tester。未提交或部署。

## [round-7] Tester · GF-018 独立验收通过

- 桌面和 320 × 480 从西山实际获得图纸后才使用回火配方。足额双击仅扣一次，缺料实际双击无扣减。桌面超时保留配方、旧剑及已付，两种场景待淬火不换剑，最后得到 13／11。两种回火试剑实等约 15 秒并各领一次 4 矿料、1 锻法，补足资源仍无精钢升阶。刷新及菜单重进复位。
- GF-012 三条首循环、GF-013 六段回归及 GF-015 普通三步通过。即时输入首次取证超窗保留，可信事件复测 53.1 ms 进入采矿。原四类通过，五路线 30/30、风险披露 20/20、10.011 秒零错误、持续交互 65.189 秒完成 4 局。
- Tester 仅新增验收记录和证据。制品哈希、截图、可信输入及状态快照见 [TEST_REPORT.md](TEST_REPORT.md)。

## [round-7] Dev-Sys · GF-019 新版山庄 Mac 试玩包交付准备

- 将已通过验收的 Web 发行原样包装成 `build/game-forge/铸剑山庄-round-7-Mac.zip`。13 个发行文件含四份许可，逐文件与原发行字节一致。包内沿用权限 0755 的原启动器、仅两句中文启动说明。包内无 QA 探针。ZIP SHA-256 `f694bd4cf6b5a6b3644bf284d35a2510f5720e1dad4d0b1fcf7a76fd6edb38e0`，10,476,837 字节。PCK `7e656dd491dd573ba4ef19aaaecba655ab51c1131d2f17e7db827df30102ff28`、HTML `00bc167d2d1a66571eb41f5025af1e707f0dfa94803358f5bc684e7359141846`。[逐文件校验](../build/game-forge/round-7/package-dev/manifest.json)
- 验证 ZIP CRC、文件集合和全部字节，用 macOS `ditto` 实际解压至新目录，复核启动器权限和文件哈希。执行解压后的包内启动器 `--no-open`，Playwright 打开 Chrome 158.0.8127.37，本机 HTML、JS、PCK 和 WASM 均为 HTTP 200。实点「新版山庄」进入初始 2 矿料，浏览器零错误。Finder 双击与默认浏览器唤起未单独测试。[主菜单](../build/game-forge/round-7/package-dev/extracted-start.png) · [新版山庄](../build/game-forge/round-7/package-dev/extracted-workshop.png) · [浏览器日志](../build/game-forge/round-7/package-dev/smoke.json)
- 此项为交付准备，未改游戏源码，未重导出 Web，不增加开发轮次。候选交独立 Tester 从最终 ZIP 验收。

## [round-7] Tester · GF-019 最终 Mac 试玩包独立验收通过

- 独立解压最终 ZIP，确认 CRC、ZIP SHA-256、启动器 0755、README 启动说明、13 个发行文件及四份许可。全部发行文件与 GF-018 发行候选同字节，包内无探针。[逐文件校验](../build/game-forge/round-7/package-qa/manifest.json)
- 用包内启动器 `--no-open` 启动后在隔离 Chrome 实跑。10.012 秒冒烟零错误；进入新版，完成西山三段并领取图纸，付料、落锤、淬火后得到淬亮回火剑 13。约 15.121 秒实际试剑归来，领取后为 5 矿料、1 锻法，刷新清空并锁回配方。[实跑状态和日志](../build/game-forge/round-7/package-qa/gameplay-output-review.json) · [完整报告](TEST_REPORT.md)
- 首次长链末尾的 HTTP 304 测试脚本断言原样留档。独立复查初载和刷新通过。此项仅为交付验收。Finder 双击及默认浏览器唤起未操作。

## [round-8] 主控 · GF-020 派单

- 先交付新版单档续玩。旧折锋谷继续刷新重开。新版记账与进度全量成档，重新开始须玩家确认；在途恢复暂停时已保存的剩余时间，离线结算单独排队。规格见 [GF-020](GF-009.md#gf-020--新版山庄单档续玩)。

# GAME_FORGE 进度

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

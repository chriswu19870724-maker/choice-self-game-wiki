# GAME_FORGE 测试报告

## [round-0] GF-001 · Tester 预检（2026-11-30）

**BLOCKED。** 当前会话工具清单与 `codex mcp list --json` 均无 Playwright MCP。项目目录的 `npm run dev` 因缺少 `package.json` 返回 ENOENT。项目已有 Godot Web 导出配置，项目入口为 `project.godot` → `scenes/main.tscn`，候选导出路径为 `build/web/index.html`。启动入口的确认单列 GF-002，项目用例映射单列 GF-003。

| 类别 | 原测试用例 | 结果 | Playwright 日志与截图 |
| --- | --- | --- | --- |
| 冒烟 | 页面加载 10 秒，控制台零 error | BLOCKED，未执行 | 未启动浏览器，无日志、无截图 |
| 全链路 | 菜单 → 开始 → 死亡 → 重开 | BLOCKED，未执行 | 无；Wiki 基线为铸造、派遣、四站、结算及失败重铸 |
| 压力 | 连续按键游玩 60 秒，得分从 0 升至正数 | BLOCKED，未执行 | 无；确认计分断言的项目适用性待 GF-003 |
| 边界 | ESC 暂停、连按、极小分辨率 | BLOCKED，未执行 | 无；确认 ESC 暂停的项目适用性待 GF-003 |

最小复现是在项目根目录列出会话已注册的 MCP，并运行 `npm --prefix "$PWD" run dev --loglevel=error`。可用的 MCP 清单显示 `cua_repl` 和 `node_repl` 已启用，`codex_app` 已禁用，未列 Playwright。npm 实测退出码 254，报缺失项目根目录 `package.json`。既有 F01–F04、S00 验证记录保留为历史基线，本次未复跑。通过轮次仍为 0，游戏缺陷失败次数未增加。

[技术规格](TECH.md) · [既有项目验收](ACCEPTANCE.md) · [任务看板及项目用例候选映射](TASK_BOARD.md)

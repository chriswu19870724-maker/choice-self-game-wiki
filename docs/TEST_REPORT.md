# GAME_FORGE 测试报告

## [round-7] GF-019 · 最终 Mac 试玩包独立交付验收（2026-12-01）

**PASS。** 使用 macOS `ditto` 将 [铸剑山庄-round-7-Mac.zip](../build/game-forge/铸剑山庄-round-7-Mac.zip) 解压至新临时目录。ZIP CRC 通过，SHA-256 为 `f694bd4cf6b5a6b3644bf284d35a2510f5720e1dad4d0b1fcf7a76fd6edb38e0`。启动器权限为 `0755`，与仓库启动器字节一致。README 两行说明双击启动和 Python 3 要求。13 个发行文件含四份许可，SHA-256 均与 GF-018 已验收发行一致。包内无 QA 探针。[逐文件校验](../build/game-forge/round-7/package-qa/manifest.json)

| 门禁 | 结论 | 观察结果和证据 |
| --- | --- | --- |
| 解压启动和冒烟 | PASS | 执行解压后的「启动试玩.command」并传入 `--no-open`，用 Playwright 1.65.1 驱动隔离 Chrome 158.0.8127.37。独立复核首屏 2.452 秒就绪，观察 10.012 秒零错误。HTML、JS、PCK、WASM 首载均为 HTTP 200，发行页面无 QA 探针。[首屏](../build/game-forge/round-7/package-qa/desktop-smoke-menu.png) · [冒烟日志](../build/game-forge/round-7/package-qa/smoke-recheck/results.json) |
| 配方解锁与铸成 | PASS | 从可见菜单进入新版山庄，在解压后的发行版真实操作。完成普通采矿和再铸，逐段派遣并领取西山任务，第三段领取后图纸解锁。回火付 3 矿料和 1 锻法，待淬火保留旧剑，主动淬火后获得淬亮回火剑 13。单独的同制品只读探针用于定位及核对状态。[第三段归来](../build/game-forge/round-7/package-qa/desktop-report-3.png) · [解锁](../build/game-forge/round-7/package-qa/desktop-collected.png) · [待淬火](../build/game-forge/round-7/package-qa/desktop-tempered-pending.png) · [出炉](../build/game-forge/round-7/package-qa/desktop-tempered-outcome.png) |
| 试剑与刷新 | PASS | 实际等待约 15.121 秒观察到归来，领取前保持 1 矿料、0 锻法。领取后按预告入账至 5 矿料、1 锻法。刷新再进新版，恢复 2 矿料、0 锻法及空装备，链进度清空，配方锁定。整条流程浏览器零错误。[预告](../build/game-forge/round-7/package-qa/desktop-tempered-trial-preview.png) · [领取](../build/game-forge/round-7/package-qa/desktop-tempered-claimed.png) · [刷新复位](../build/game-forge/round-7/package-qa/desktop-relocked.png) · [实跑核对](../build/game-forge/round-7/package-qa/gameplay-output-review.json) |

首次长链在完成刷新后触发测试脚本断言，脚本要求刷新后的 JS 也返回 HTTP 200，实际为正常的缓存验证 HTTP 304。原始断言、浏览器日志及快照均保留。按首载 HTTP 200、刷新允许 HTTP 200／304 重新核对实跑证据，并独立复跑冒烟和刷新。包和游戏代码均未改。[原始断言](../build/game-forge/round-7/package-qa/desktop-failure.json) · [启动器日志](../build/game-forge/round-7/package-qa/launcher.log)

Finder 双击与默认浏览器唤起未操作。原版四类门禁沿用下方来自同字节发行文件的独立验收，本项计为交付验收。

## [round-7] GF-018 · 回火图纸配方独立验收（2026-12-01）

**PASS，回火配方专项及新旧回归门禁全部通过。** Chrome `158.0.8127.37`、Playwright `1.65.1`。发行候选 `http://127.0.0.1:8769/gf018-final-v1/www/release/`，PCK SHA-256 `7e656dd491dd573ba4ef19aaaecba655ab51c1131d2f17e7db827df30102ff28`，HTML SHA-256 `00bc167d2d1a66571eb41f5025af1e707f0dfa94803358f5bc684e7359141846`。无探针发行包独立收到实际输入并记录截图和控制台。使用同源只读探针定位画布和读状态。[制品校验](../build/game-forge/round-7/qa/artifacts.sha256)

| 门禁 | 结论 | 发行包实测 |
| --- | --- | --- |
| 图纸与配方门槛 | PASS | 初始和第三段归来未领取均无回火入口。第三段领完才显示图纸收藏及配方解锁，能读到 3 矿料 + 1 锻法、11／13 剑况及试剑额外回报。[桌面归来未领](../build/game-forge/round-7/qa/target/desktop-report-3.png) · [桌面解锁](../build/game-forge/round-7/qa/target/desktop-collected.png) |
| 付料、缺料与保留 | PASS | 1280 × 800 与 320 × 480 实点双击，均只扣一次 3 矿料及 1 锻法，余额 4/1 → 1/0。桌面 6 秒超时仍锁定已付回火配方、原剑和余额，免费重计时不扣料。两种视口待淬火均保留粗制铁剑 8，未自动替换，未开放派遣。出炉后缺 2 矿料、1 锻法时按钮可见且禁用，实际双击均无扣减或入炉记录。[超时](../build/game-forge/round-7/qa/target/desktop-tempered-timeout.png) · [待淬火保留旧剑](../build/game-forge/round-7/qa/target/desktop-tempered-pending.png) · [窄屏缺料实点](../build/game-forge/round-7/qa/target/narrow-unaffordable-click.png) |
| 两种出炉与回报 | PASS | 主动淬火才替换为桌面淬亮回火剑 13 或窄屏回火剑 11，两个名称、数值和紫色系画面均可读。两种回火剑都预告 15 秒、4 矿料、1 锻法，实际等待 15.618／16.133 秒，领取后 1 矿料、0 锻法 → 5 矿料、1 锻法。补足资源后回火配方重新可用，精钢升阶入口仍未开放。[窄屏回火 11](../build/game-forge/round-7/qa/target/narrow-tempered-outcome.png) · [桌面试剑预告](../build/game-forge/round-7/qa/target/desktop-tempered-trial-preview.png) · [淬亮回火 13 与领取](../build/game-forge/round-7/qa/target/desktop-tempered-claimed.png) |
| 状态清空 | PASS | 桌面由完成态直接刷新，窄屏返回菜单重进。均恢复 2 矿料、0 锻法及空装备，链进度清空，配方重新锁定。两场浏览器和请求零错误。[桌面刷新复位](../build/game-forge/round-7/qa/target/desktop-relocked.png) · [窄屏菜单复位](../build/game-forge/round-7/qa/target/narrow-relocked.png) · [实点、日志、账面和时序](../build/game-forge/round-7/qa/target/results.json) |

| 回归门禁 | 结论 | 观察结果和证据 |
| --- | --- | --- |
| GF-012 新版三路径 | PASS | 采矿再铸、偏早试剑、命中试剑首循环分别为 38.631、23.478、24.251 秒。回报、资源和升级仍按 8、12、14 原结论，连按、旧剑、再派遣、刷新与原版隔离均维持。[三路径日志](../build/game-forge/round-7/qa/gf012/results.json) |
| GF-013 西山三段 | PASS | 回火专项贯穿桌面与窄屏共六段，实际等待 10.346–11.290 秒。逐段保留确认前披露、双击单次、在途和未领取不推进、短报与回报快照一致、图纸仅末段领取、后续派遣及清空。[任务链快照及日志](../build/game-forge/round-7/qa/target/results.json) · [末段仍待领取](../build/game-forge/round-7/qa/target/narrow-report-3.png) |
| GF-015 三步铸造 | PASS | 桌面和窄屏复测普通首铸、再铸、旧剑保留、独立淬火及超时免费计时。两种视口录到真实火星和白汽。另一次把两个位置预定位，可信淬火点击后 53.1 ms 实点采矿进入预告，反馈不锁输入。[普通三步日志](../build/game-forge/round-7/qa/gf015/results.json) · [窄屏火星](../build/game-forge/round-7/qa/frames/narrow-sparks.png) · [窄屏白汽](../build/game-forge/round-7/qa/frames/narrow-steam.png) · [即时下一步](../build/game-forge/round-7/qa/quick-rerun/results.json) |
| 原版 10 秒冒烟 | PASS | 6.733 秒可操作，8.951 秒收到真实落锤结果，观察 10.011 秒零错误。[首屏](../build/game-forge/round-7/qa/supplement/smoke-ready.png) · [日志](../build/game-forge/round-7/qa/supplement/results.json) |
| 原版全链路 | PASS | F01–F04、S00 各 6 项均通过，5/5 路线、30/30 检查、20/20 次确认前风险披露。[失败结算](../build/game-forge/round-7/qa/full/F01-settlement.png) · [较安全结算](../build/game-forge/round-7/qa/full/S00-settlement.png) · [逐项日志](../build/game-forge/round-7/qa/full/results.json) |
| 原版持续交互 | PASS | 65.189 秒、93 次真实点击、4 次重开，共 6 次预期落锤。[持续交互](../build/game-forge/round-7/qa/supplement/pressure-fresh-after-sixty-seconds.png) · [输入时序](../build/game-forge/round-7/qa/supplement/results.json) |
| 原版边界 | PASS | 320 × 480 维持超时、连按、回退、重铸、刷新及已确认路线一致性。[超时](../build/game-forge/round-7/qa/supplement/boundary-timeout-narrow.png) · [状态保持](../build/game-forge/round-7/qa/supplement/boundary-route-preservation-narrow.png) · [日志](../build/game-forge/round-7/qa/supplement/results.json) |

首次 GF-015 即时输入取证保留 FAIL。最小序列为淬火后由脚本查询下一个按钮再点击，可信输入相隔 501.4 ms，实际进入采矿但超过 460 ms 取证窗。改为使用同一候选已从画面定位的按钮位置、监听出炉后发下一次独立输入，取证 53.1 ms 通过。游戏实现和候选未改。[首次取证](../build/game-forge/round-7/qa/frames/results.json) · [复测](../build/game-forge/round-7/qa/quick-rerun/results.json)

## [round-6] GF-017 · 最终 Mac 试玩包独立交付验收（2026-12-01）

**PASS。** 使用 macOS `ditto -x -k` 在新临时目录解压 [铸剑山庄-round-6-Mac.zip](../build/game-forge/铸剑山庄-round-6-Mac.zip)。ZIP CRC 全部通过，SHA-256 `edecd408aecf1724a54ff394c15cb61d3ceca2b61f0f70cfdced5aa1985a73c8`。解压后的「启动试玩.command」为 `0755`，原样复用现有启动器。README 只有双击启动和 Python 3 要求。13 个发行文件含四份许可，SHA-256 均与已验收 round-6 候选相同。包内无 QA 探针。[逐文件校验](../build/game-forge/round-6/package-qa/manifest.json)

| 门禁 | 结论 | 观察结果和证据 |
| --- | --- | --- |
| 解压启动及 10 秒观察 | PASS | 实际执行包内启动器 `--no-open`，由隔离 Chrome `158.0.8127.37` / Playwright `1.65.1` 打开生成的本机地址。中文菜单 3.397 秒可操作，观察 10.012 秒零控制台 error、页面异常和失败请求。首次打开及刷新，HTML、JS、PCK、WASM 均返回 HTTP 200。[启动日志](../build/game-forge/round-6/package-qa/launcher.log) · [10 秒截图](../build/game-forge/round-6/package-qa/package-smoke-ten-seconds.png) |
| 新版山庄实际首循环 | PASS | 从中文菜单进入，新版起始 2 矿料。实际入炉、锻打、淬火，只有淬火才入槽粗制铁剑 8。真实派遣试剑，等待 15.155 秒后领取 2 矿料、1 锻法，实际升为精钢剑 12 并将两项资源用完。从菜单可操作到再投入 21.309 秒，随后继续确认采矿出发。返回菜单或刷新，重新进入恢复初始。发行包实际输入、截图及控制台独立留存，外置只读参考仅用于定位和读状态。[待淬火](../build/game-forge/round-6/package-qa/package-awaiting-quench.png) · [领取](../build/game-forge/round-6/package-qa/package-claimed.png) · [精钢剑](../build/game-forge/round-6/package-qa/package-reinvested.png) · [刷新截图](../build/game-forge/round-6/package-qa/package-refreshed-workshop.png) · [操作与浏览器结果](../build/game-forge/round-6/package-qa/results.json) |

验证范围为包内启动器、回环服务与 Chrome 实际打开，默认浏览器自动唤起和 Finder 双击未单独实测。原四类门禁沿用同字节 round-6 制品的独立结果。此项是最终包装验证，开发轮次维持。

## [round-6] GF-015 · 新版铸造台三步独立验收（2026-12-01）

**PASS，三步专项、新版回归与原版四类门禁全部通过。** Chrome `158.0.8127.37`、Playwright `1.65.1`。发行候选 `http://127.0.0.1:8768/gf015-final-v2/www/release/`，PCK SHA-256 `fae5a5e547052901116f3a3d582be5d396d04a0221700b7c30aa5eec6053d900`，HTML SHA-256 `37759403ca20735b7817414f9dbfab96518521836281bd3445b37cc55b3953b0`。无探针发行包独立收到实际输入并记录截图和控制台。使用同源只读探针定位画布和读状态。[制品校验](../build/game-forge/round-6/qa/artifacts.sha256)

| 门禁 | 结论 | 发行包实测 |
| --- | --- | --- |
| 三步可见及各自扣料 | PASS | 1280 × 800 与 320 × 480 可实点入炉、锻打、淬火，阶段文字可读。入炉双击只扣 2 矿料一次，显示点亮炉膛、亮剑坯和原时机轨道。锻打双击只记录一锤，停点锁定并显示下一动作为「淬火」。[窄屏未入炉](../build/game-forge/round-6/qa/frames/narrow-idle.png) · [桌面炉火](../build/game-forge/round-6/qa/frames/desktop-heating.png) · [窄屏炉火](../build/game-forge/round-6/qa/frames/narrow-heating.png) |
| 待淬火和超时 | PASS | 待淬火时只保留锁定的品质，账面和原装备不变，派遣、再铸和升阶入口隐藏，等待后不自行出炉。桌面再铸 6 秒超时仍保留粗制铁剑 8 及剩余 2 矿料，免费重计时没有再次扣料。两种视口至少一次用后续独立单击完成淬火。[再铸超时](../build/game-forge/round-6/qa/target-desktop-rerun/desktop-reforge-timeout.png) · [保留旧剑待淬火](../build/game-forge/round-6/qa/target-desktop-rerun/desktop-reforge-pending.png) |
| 出炉、品质、反馈不锁输入 | PASS | 桌面首铸粗制铁剑 8、再铸淬亮铁剑 10；窄屏首铸淬亮 10、再铸粗制 8。每次淬火只入槽一次，首铸双击亦无重复结果。名称、剑况和不同色调可见。隔离实测的可信指针事件相距 309.2 ms，淬火后在白汽持续窗内实点采矿进入预告，当页刚可操作时探针仍有 416.5 ms 特效时长。桌面和窄屏均录到锻打火星和淬火白汽并与消失对照。[桌面火星](../build/game-forge/round-6/qa/frames/desktop-sparks.png) · [窄屏火星](../build/game-forge/round-6/qa/frames/narrow-sparks.png) · [桌面白汽](../build/game-forge/round-6/qa/frames/desktop-steam.png) · [窄屏白汽](../build/game-forge/round-6/qa/frames/narrow-steam.png) · [快速进入采矿](../build/game-forge/round-6/qa/frames/quick-desktop-input-during-cooling.png) · [帧与可信输入时序](../build/game-forge/round-6/qa/frames/results.json) |

专项全程记录含派遣、领取、后续预告和刷新恢复。桌面和窄屏通过，浏览器及请求无错误。[桌面过程](../build/game-forge/round-6/qa/target-desktop-rerun/results.json) · [窄屏过程](../build/game-forge/round-6/qa/target/narrow.json)

| 回归门禁 | 结论 | 观察结果和证据 |
| --- | --- | --- |
| GF-012 新版三路径 | PASS | 保留全部旧断言，实际增加淬火。采矿再铸、偏早试剑、命中试剑首循环分别为 34.900、21.491、24.127 秒。三条普通派遣实等约 15 秒，账面、升级、连按、旧剑保留、隔离及刷新均维持。[三路径日志](../build/game-forge/round-6/qa/gf012-independent-clicks/results.json) · [窄屏再铸](../build/game-forge/round-6/qa/gf012-independent-clicks/mining-reinvested.png) |
| GF-013 西山三段 | PASS | 桌面与 320 × 480 以实际三步首铸和再铸解锁任务链，重跑六段约 10 秒等待、逐段披露、双击单次、在途和未领不推进、图纸仅末段领取、后续普通任务和离开清空。[任务链日志](../build/game-forge/round-6/qa/gf013/results.json) · [窄屏图纸](../build/game-forge/round-6/qa/gf013/narrow-collected.png) |
| 原版 10 秒冒烟 | PASS | 5.032 秒可操作，6.666 秒收到真实落锤结果，观察 10.010 秒零错误。[首屏](../build/game-forge/round-6/qa/supplement/smoke-ready.png) · [冒烟日志](../build/game-forge/round-6/qa/supplement/results.json) |
| 原版全链路 | PASS | F01–F04、S00 各 6 项均通过，5/5 路线、30/30 检查、20/20 次确认前风险披露。桌面与窄屏原版首屏与 round-5 逐字节一致。[失败结算](../build/game-forge/round-6/qa/full/F01-settlement.png) · [较安全结算](../build/game-forge/round-6/qa/full/S00-settlement.png) · [逐项日志](../build/game-forge/round-6/qa/full/results.json) |
| 原版 60 秒持续交互 | PASS | 持续 73.362 秒，164 次真实点击、7 次重开，完成 4 条 F01 与 3 条 S00，共 11 次预期落锤。[持续交互](../build/game-forge/round-6/qa/supplement/pressure-fresh-after-sixty-seconds.png) · [输入时序](../build/game-forge/round-6/qa/supplement/results.json) |
| 原版边界 | PASS | 320 × 480 维持超时、连按、回退、重铸、刷新及已确认路线一致性。[超时](../build/game-forge/round-6/qa/supplement/boundary-timeout-narrow.png) · [路线保持](../build/game-forge/round-6/qa/supplement/boundary-route-preservation-narrow.png) · [边界日志](../build/game-forge/round-6/qa/supplement/results.json) |

保留两次最初未通过的取证。桌面专项在「淬火 → 取两张截图 → 试剑」中确认试剑已进入预告，测试采集时间超过 460 ms，之后用无中间截屏的可信输入时序复测。GF-012 首次窄屏在「试剑 → 立即取消预览」两次使用同一坐标 (156, 386)，取消动作留在预告。分开点击复测实测间隔 882 ms，取消生效并通过全链路。本轮结论基于相同候选，两种用例均未改实现。[首次桌面取证](../build/game-forge/round-6/qa/target/desktop-failure.json) · [首次窄屏取证](../build/game-forge/round-6/qa/gf012/mining-failure.json) · [分开点击证据](../build/game-forge/round-6/qa/gf012-independent-clicks/mining.json)

## [round-5] GF-013 · 西山遗窑三段任务链独立验收（2026-12-01）

**PASS，三段任务专项、新版三路径及原版四类门禁全部通过。** Chrome `158.0.8127.37`、Playwright `1.65.1`。发行候选 `http://127.0.0.1:8767/gf013-final-v1/www/release/`，PCK SHA-256 `d1af2f3a503029d48b4b9f95e1ce18dbaa79939495432e7a9cc4dfa4fb9a23e8`，HTML SHA-256 `f55ad7383153955ed614c6f7868e607dd83b7e73b5ae84bf4026d01390db672f`。同源只读探针用于定位实际画布按钮、核对快照。无探针发行包独立收到实际输入并留存截图与控制台结果。[制品校验](../build/game-forge/round-5/qa/artifacts.sha256)

| 阶段 | 结论 | 发行包实测 |
| --- | --- | --- |
| 解锁及顺序 | PASS | 初始、首铸、第一次普通领取后均无任务链入口。首次再投入才出现 0/3 和「西山找矿」。取消预览无已确认派遣、无奖励或进度变化。每次仅开放当前一段，双击确认只派一次。[未解锁](../build/game-forge/round-5/qa/target/narrow-before-unlock.png) · [刚解锁](../build/game-forge/round-5/qa/target/narrow-unlocked.png) |
| 西山找矿 | PASS | 出发前可见划痕、携剑、10 秒、2 矿料。归来短报给出封着的窑门，领取一次使矿料 2 → 4、进度 0/3 → 1/3。桌面和窄屏实际等待 10.110 和 10.211 秒。[桌面预告](../build/game-forge/round-5/qa/target/desktop-preview-1.png) · [窄屏短报](../build/game-forge/round-5/qa/target/narrow-report-1.png) |
| 探查遗窑 | PASS | 确认前披露工匠记号和 1 锻法，短报给出陶板与半张回火图。仅领取使锻法 0 → 1，进度 1/3 → 2/3。实际等待 10.154 和 10.075 秒。[桌面预告](../build/game-forge/round-5/qa/target/desktop-preview-2.png) · [窄屏短报](../build/game-forge/round-5/qa/target/narrow-report-2.png) |
| 带回图纸 | PASS | 确认前披露空心砖和回火图纸，归来短报与订单匹配。未领保持 2/3 且无收藏标记，领取一次后才显示 3/3 与「回火图纸已收藏」，矿料、锻法原样。实际等待 10.161 和 10.065 秒。[桌面待领](../build/game-forge/round-5/qa/target/desktop-report-3.png) · [窄屏收藏](../build/game-forge/round-5/qa/target/narrow-collected.png) |
| 后续及清空 | PASS | 完成后普通采矿和试剑可选。桌面实跑普通试剑原 15 秒回报，到账另加 2 矿料、1 锻法，保持 3/3 与图纸。由完成态直接刷新、或在窄屏返回菜单后重进，均恢复 2 矿料、0 锻法及空装备，无图纸。桌面和 320 × 480 的关键中文可读，窄屏确认可滚动触达。[后续普通试剑](../build/game-forge/round-5/qa/target/desktop-ordinary-claimed-after-chain.png) · [刷新清空](../build/game-forge/round-5/qa/target/desktop-reset.png) |

六次在途均额外在约 9.1 秒检查，保持本段已确认快照，未出现领取入口。归来未领阶段仍保持进度与余额，三次双击领取各只有一条发行包入账日志，快照清空才显示下一段。桌面和窄屏均零浏览器或请求错误。[发行日志、时序及状态](../build/game-forge/round-5/qa/target/results.json)

| 回归门禁 | 结论 | 观察结果和证据 |
| --- | --- | --- |
| GF-012 新版三路径 | PASS | 采矿再铸余 2 矿料得粗制 8，偏早试剑余 0 矿料/0 锻法得精钢 12，命中试剑余 1 矿料/0 锻法得精钢 14。首循环分别为 31.859、19.149、20.824 秒。实等普通派遣 15 秒，连按、再铸超时保留旧剑、补料后禁止重复升级、继续派遣、隔离及刷新均维持。[三路径日志](../build/game-forge/round-5/qa/baseline/results.json) · [窄屏再铸](../build/game-forge/round-5/qa/baseline/mining-reinvested.png) |
| 原版 10 秒冒烟 | PASS | 从菜单到原版 4.869 秒可操作，6.326 秒收到真实落锤结果，观察 10.011 秒零错误。[首屏](../build/game-forge/round-5/qa/supplement/smoke-ready.png) · [日志](../build/game-forge/round-5/qa/supplement/results.json) |
| 原版全链路 | PASS | F01–F04、S00 各 6 项均通过，5/5 路线、30/30 检查、20/20 次确认前风险披露。实际失败、重铸、完成及安全避损符合基线。[失败结算](../build/game-forge/round-5/qa/full/F01-settlement.png) · [较安全结算](../build/game-forge/round-5/qa/full/S00-settlement.png) · [逐项日志](../build/game-forge/round-5/qa/full/results.json) |
| 原版 60 秒持续交互 | PASS | 68.697 秒、164 次真实点击、7 次重开，完成 4 条 F01 与 3 条 S00，共 11 个预期落锤结果。[持续交互](../build/game-forge/round-5/qa/supplement/pressure-fresh-after-sixty-seconds.png) · [输入时序](../build/game-forge/round-5/qa/supplement/results.json) |
| 原版边界 | PASS | 320 × 480 通过超时、连按、回退、重铸、刷新及状态一致性。刷新回菜单后再进入原版为空路线。[超时](../build/game-forge/round-5/qa/supplement/boundary-timeout-narrow.png) · [状态保持](../build/game-forge/round-5/qa/supplement/boundary-route-preservation-narrow.png) · [边界日志](../build/game-forge/round-5/qa/supplement/results.json) |

本次结论适用于上述本机 Chrome Web 候选。图纸已在会话内收藏，配方用途由后续验收覆盖。

## [round-4] GF-012 · 新版山庄最小闭环独立验收（2026-12-01）

**PASS，新版专项与原版四类门禁全部通过。** Chrome `158.0.8127.37`、Playwright `1.65.1`。发行候选 `http://127.0.0.1:8766/gf012-final-v2/www/release/`，PCK SHA-256 `88e297b80232337f1b452b362b2437d1ad88aa5d913859942cec2481d99ae5fc`，HTML SHA-256 `5b7a9b794f6fd2cd5b3b1102e59f861169f967e473d7ebdcea4f562c9d1d0c64`。发行包无浏览器探针，实际收到输入并独立记录控制台和截图。同源只读探针用于定位画布和读状态。[制品校验](../build/game-forge/round-4/qa/artifacts.sha256)

| 手算路径 | 结论 | 发行包实测 |
| --- | --- | --- |
| 320 × 480 采矿再铸 | PASS | 初始 2 矿料，入炉后 0。首铸超时免费重试，命中得淬亮铁剑，剑况 10。等待 15.093 秒后回报可领取，领取一次到账 4 矿料、0 锻法。再铸扣 2，故意超时仍持旧剑，免费重试实际落锤后才换为剑况 8 粗制铁剑。首循环 31.953 秒。[窄屏菜单](../build/game-forge/round-4/qa/target/mining-menu.png) · [预告](../build/game-forge/round-4/qa/target/mining-preview.png) · [再铸超时保留旧剑](../build/game-forge/round-4/qa/target/mining-reinvest-timeout-old-sword.png) · [再铸完成](../build/game-forge/round-4/qa/target/mining-reinvested.png) |
| 1280 × 800 偏早试剑升阶 | PASS | 粗制铁剑剑况 8，预告 2 矿料、1 锻法。15.055 秒可领取。升为精钢剑 12，余额 0 矿料、0 锻法。首循环 19.446 秒。[预告](../build/game-forge/round-4/qa/target/early-trial-preview.png) · [归来待领取](../build/game-forge/round-4/qa/target/early-trial-returned.png) · [升阶](../build/game-forge/round-4/qa/target/early-trial-reinvested.png) |
| 1280 × 800 命中试剑对照 | PASS | 淬亮铁剑剑况 10，确认前明确额外 1 份矿料，预告 3 矿料、1 锻法。15.030 秒可领取。升为精钢剑 14，余 1 矿料、0 锻法，首循环 22.017 秒。第二次试剑领取后持有 4 矿料、1 锻法，精钢剑仍无再升级入口。[加成预告](../build/game-forge/round-4/qa/target/hit-trial-preview.png) · [升阶](../build/game-forge/round-4/qa/target/hit-trial-reinvested.png) · [补料后仍不能重复升阶](../build/game-forge/round-4/qa/target/hit-trial-steel-with-upgrade-resources.png) |

三条均从中文主菜单一键进入，关键中文可读，窄屏可滚动操作。预览切换和取消时未建立派遣快照，确认才建立。约 14.2 秒时仍在旅途，无领取入口，归来后余额也等到领取才变化。资源不足点击、入炉/出发/领取/升级连按均有负向断言。每条首循环后完成第二次派遣，退出重进和付料后刷新均恢复 2 矿料、0 锻法与空装备。随后从菜单进入原版，风险选择保持初始，桌面和窄屏原版首屏与 round-3 PNG 逐字节一致。三条截图和日志无浏览器或请求错误。[发行日志、输入与状态](../build/game-forge/round-4/qa/target/results.json) · [里程碑时间](../build/game-forge/round-4/qa/target/milestones.json)

| 原版门禁 | 结论 | 观察结果和证据 |
| --- | --- | --- |
| 10 秒冒烟 | PASS | 从新菜单进入原版，3.077 秒可操作，4.242 秒收到真实落锤结果，观察 10.012 秒零错误。[首屏](../build/game-forge/round-4/qa/supplement/smoke-ready.png) · [日志](../build/game-forge/round-4/qa/supplement/results.json) |
| 全链路 | PASS | 原 F01–F04、S00 各 6 项均通过，5/5 路线、30/30 检查、20/20 次确认前风险披露。旧断言照旧，增加了从菜单进入的实际操作。[失败结算](../build/game-forge/round-4/qa/full/F01-settlement.png) · [安全结算](../build/game-forge/round-4/qa/full/S00-settlement.png) · [逐项日志](../build/game-forge/round-4/qa/full/results.json) |
| 60 秒持续交互 | PASS | 65.202 秒、164 次真实点击、7 次重开，完成 4 条 F01 与 3 条 S00，共 11 个预期落锤结果。[持续交互重开](../build/game-forge/round-4/qa/supplement/pressure-fresh-after-sixty-seconds.png) · [输入时序](../build/game-forge/round-4/qa/supplement/results.json) |
| 边界 | PASS | 320 × 480 通过原版超时、连按、选暂定路线后回退、重铸和刷新。回退及重铸保留已确认路线，刷新回主菜单后可进入干净旧版会话。[超时](../build/game-forge/round-4/qa/supplement/boundary-timeout-narrow.png) · [路线保留](../build/game-forge/round-4/qa/supplement/boundary-route-preservation-narrow.png) · [边界日志](../build/game-forge/round-4/qa/supplement/results.json) |

本次结论适用于上述本机 Chrome Web 候选。里程碑中的页面到达时间取自截图落盘时间，首循环及等待时间取自实测会话的单调时钟。

## [round-3] GF-011 · 最终 Mac 试玩包独立交付验收（2026-12-01）

**PASS。** 使用 macOS `ditto -x -k` 在新临时目录解压最终 [折锋谷-round-3-Mac.zip](../build/game-forge/折锋谷-round-3-Mac.zip)。ZIP CRC 全部通过，SHA-256 为 `4158eba34497dfa9a86cbcba47da86152fa9b2856a692bae39c0598a289b7852`。解压后的「启动试玩.command」权限为 `0755`，字节与现有启动器一致。README 只有双击启动和 Python 3 要求。12 个发行文件逐个与已验收 round-3 候选的 SHA-256 匹配，包内只有这些文件、启动器和 README，浏览器确认包内无 QA 探针。[逐文件校验](../build/game-forge/round-3/package-qa/manifest.json)

| 门禁 | 结论 | 观察结果和证据 |
| --- | --- | --- |
| 解压后启动及 10 秒观察 | PASS | 实际执行包内启动器，使用 `--no-open`，由隔离 Chrome `158.0.8127.37` / Playwright `1.65.1` 打开生成的本机地址。首屏 3.536 秒可操作，观察 10.011 秒零控制台 error、页面异常和失败请求。首次打开及刷新，HTML、JS、PCK、WASM 的 HTTP 响应均为 200。[启动日志](../build/game-forge/round-3/package-qa/launcher.log) · [初始截图](../build/game-forge/round-3/package-qa/F01-before-start.png) |
| 真实失败、重铸与刷新 | PASS | 从解压后的无探针发行包操作 F01，完成首铸、派遣、四站选择。四次确认前的风险披露均可见，松风口失败仅结算剑折断及阿禾轻伤返庄。继续真实落锤重铸，看到 Demo 结束；刷新与初始截图逐像素相同，新一轮路线未确认。外置只读参考单独运行，用于定位控件和核对状态。发行包实际输入、截图及控制台独立留存。[失败结算](../build/game-forge/round-3/package-qa/F01-settlement.png) · [重铸结束](../build/game-forge/round-3/package-qa/F01-end.png) · [刷新截图](../build/game-forge/round-3/package-qa/F01-fresh-after-refresh.png) · [浏览器结果和输入](../build/game-forge/round-3/package-qa/results.json) |

测试覆盖包内启动器、回环服务与 Chrome 实际打开，默认浏览器自动唤起和 Finder 双击未单独实测。此项是同字节游戏制品的最终包装检查，沿用 round-3 四类结论并维持开发轮次。

## [round-3] GF-007 · 落锤音效独立验收（2026-12-01）

**PASS，音效专项和四类门禁通过。** Chrome `158.0.8127.37`、Playwright `1.65.1`。发行候选 `http://127.0.0.1:8765/gf007-dedicated-v1/www/release/`，PCK SHA-256 `41402e4065fc34f25cc3f8575cd8f2c990cba1704b14476d1a29ab63c8cd0597`，HTML SHA-256 `6dd9d33b2a7dbee7d84a2ab8954ea9a62bbae4fc80cd9843e037cdbe5dbe3a9f`。[制品校验清单](../build/game-forge/round-3/qa/artifacts.sha256)

| 门禁 | 结论 | 观察结果和证据 |
| --- | --- | --- |
| Chrome 可出声、各一次 | PASS | Chrome 保持缺省输出连接，录音监听了送到浏览器目的节点的真实 PCM。桌面偏早连按三次、重试后主动偏晚、失败后重铸、窄屏命中、恢复后的新一次落锤，各有一次播放起音。可信 `pointerup` 与首个超过阈值的 PCM 样本落在同一音频时间量化刻度。五段有声 WAV 的有效样本逐字节一致，约 72.94 ms，归一化峰值 0.344888。用 PCM 复核，未测扬声器端延迟。[偏早](../build/game-forge/round-3/qa/target-aligned/desktop-early.wav) · [主动偏晚](../build/game-forge/round-3/qa/target-aligned/desktop-active-late.wav) · [重铸](../build/game-forge/round-3/qa/target-aligned/desktop-reforge.wav) · [窄屏命中](../build/game-forge/round-3/qa/target-aligned/narrow-hit.wav) · [窄屏截图](../build/game-forge/round-3/qa/target-aligned/narrow-hit.png) · [时序](../build/game-forge/round-3/qa/target-aligned/results.json) · [PCM 复核](../build/game-forge/round-3/qa/target-aligned/pcm-independent-check.json) |
| 静音边界、刷新与恢复 | PASS | 只点开始及 6 秒超时均录得全零。音频上下文挂起期间真实落锤，游戏仍给出结果，未创建音源；恢复后录得全零，下一次主动落锤恢复一声并可继续派遣。窄屏刷新并再点击开始以重新启用音频，录音仍为全零。[开始录音](../build/game-forge/round-3/qa/target-aligned/desktop-start-silent.wav) · [超时录音](../build/game-forge/round-3/qa/target-aligned/desktop-timeout-silent.wav) · [挂起结果](../build/game-forge/round-3/qa/target-aligned/blocked-strike-visible.png) · [恢复录音](../build/game-forge/round-3/qa/target-aligned/desktop-resumed-silent.wav) · [新的落锤声](../build/game-forge/round-3/qa/target-aligned/desktop-fresh-strike-after-resume.wav) · [刷新后录音](../build/game-forge/round-3/qa/target-aligned/narrow-refresh-unlocked-silent.wav) |
| Chrome 进程静音及音频不可用 | PASS | 用 Chrome `--mute-audio` 验证进程级静音，标签级静音未实测。另单独拒绝音效专用 Web Audio 构造，保留 Godot 自身上下文；两种环境均以三次真实连按得到一次判定、保留火星与文字，可进入简报并确认出发，浏览器零错误。两种环境的火星实帧均在落锤后约 37 ms，轨道内变化像素为 0。[静音火星](../build/game-forge/round-3/qa/visual-degradation/browser-mute-spark-frame.png) · [静音派遣](../build/game-forge/round-3/qa/visual-degradation/browser-mute-blocked-dispatch.png) · [进程静音日志](../build/game-forge/round-3/qa/visual-degradation/browser-mute-results.json) · [不可用火星](../build/game-forge/round-3/qa/visual-degradation/constructor-spark-frame.png) · [不可用派遣](../build/game-forge/round-3/qa/visual-degradation/constructor-blocked-dispatch.png) · [构造拒绝日志](../build/game-forge/round-3/qa/visual-degradation/constructor-results.json) |
| 10 秒冒烟 | PASS | 首屏可操作 4.097 秒，真实落锤结果 5.550 秒。观察 10.012 秒零控制台 error、页面异常或失败请求。[首屏](../build/game-forge/round-3/qa/supplement/smoke-ready.png) · [运行日志](../build/game-forge/round-3/qa/supplement/results.json) |
| 全链路 | PASS | F01–F04、S00 均跑完，5/5 路线、30/30 检查、20/20 次确认前风险披露。四条失败路线结算后能重铸，安全路线保留避损提示。[失败结算](../build/game-forge/round-3/qa/full/F01-settlement.png) · [较安全结算](../build/game-forge/round-3/qa/full/S00-settlement.png) · [逐项日志](../build/game-forge/round-3/qa/full/results.json) |
| 60 秒持续交互 | PASS | 64.275 秒、132 次真实点击、6 次重开，完成 3 条 F01 与 3 条 S00，共 9 个应有落锤结果。[持续交互重开](../build/game-forge/round-3/qa/supplement/pressure-fresh-after-sixty-seconds.png) · [输入时序](../build/game-forge/round-3/qa/supplement/results.json) |
| 边界 | PASS | 320 × 480 通过超时、连按、路线保存和刷新。回退及重铸保留已确认路线，刷新清空。[超时](../build/game-forge/round-3/qa/supplement/boundary-timeout-narrow.png) · [路线保留](../build/game-forge/round-3/qa/supplement/boundary-route-preservation-narrow.png) · [刷新](../build/game-forge/round-3/qa/supplement/boundary-refresh-clears-narrow.png) · [边界日志](../build/game-forge/round-3/qa/supplement/results.json) |

首次专项报告保留 FAIL。最小序列为挂起音频 → 实际落锤 → 恢复 → 重试 → 开始 → 新一次落锤。原脚本从准备采样的时刻开始计时，将探针定位按钮及发送输入的等待计入 240 ms 门槛，虽然该次已经录到一声。以发行页面实际接收的可信指针事件和 PCM 对齐后，同一候选通过。[原始报告](../build/game-forge/round-3/qa/target/results.json) · [对齐复测](../build/game-forge/round-3/qa/target-aligned/results.json)

## [round-2] GF-006 · 单次落锤火星独立验收（2026-11-30）

**PASS，专项和四类门禁全部通过。** Chrome `158.0.8127.37`、Playwright `1.65.1`。通过 `http://127.0.0.1:8765/gf006-v2/www/release/` 实测发行包。发行 PCK SHA-256 `36447536996a7c8bb170a048e0513f855c6ba9f4c0bc43cf482921b63c2945d2`。同源只读探针用于定位画布及读取路线事实，截图和 Chrome 控制台来自独立收到实际输入的发行包。核对了 Kenney 原包的 CC0 1.0 许可与透明 `star_01.png` 的文件哈希。[制品校验清单](../build/game-forge/round-2/qa/artifacts.sha256)

| 门禁 | 结论 | 观察结果和证据 |
| --- | --- | --- |
| 火星出现、淡出与轨道可读 | PASS | 1280 × 800 的偏早、重试后主动偏晚和失败后重铸，以及 320 × 480 的命中均在落锤后出现一次时机停点旁的火星，随后消失。实拍帧与淡出后画面对照，火星区为约 18 × 18–20 px，时机轨道内变化像素为 0。窄屏命中连点 3 次，仅一条结果和一处火星。[桌面偏早](../build/game-forge/round-2/qa/target/desktop-early-spark.png) · [桌面偏晚](../build/game-forge/round-2/qa/target/desktop-retry-late-spark.png) · [重铸](../build/game-forge/round-2/qa/target/desktop-reforge-spark.png) · [窄屏命中](../build/game-forge/round-2/qa/target/narrow-hit-rapid-clicks-spark.png) · [同屏淡出后](../build/game-forge/round-2/qa/target/narrow-hit-rapid-clicks-settled.png) |
| 开始、超时、快速切页与刷新 | PASS | 只点击开始无火星，6 秒超时即时与消失后画面一致。另一次主动落锤先录得可见火星，随后真实点击派遣和返回，落锤后 150.5 ms 已返回，210.2 ms 的真实帧已无火星。该帧仍早于 340 ms 的自然结束；两次切页均可操作。主动落锤后 39 ms 开始刷新，回到与初始逐像素一致的画面。专项记录 70 条本地或浏览器内部请求，外部请求和浏览器错误均为 0。[仅开始](../build/game-forge/round-2/qa/target/narrow-started.png) · [超时](../build/game-forge/round-2/qa/target/desktop-timeout-immediate.png) · [切页前快照](../build/game-forge/round-2/qa/target/rapid-strike-active.png) · [返回帧](../build/game-forge/round-2/qa/target/rapid-dispatch-return.png) · [刷新](../build/game-forge/round-2/qa/target/rapid-refresh-clean.png) · [专项输入时序及控制台](../build/game-forge/round-2/qa/target/results.json) |
| 10 秒冒烟 | PASS | 首屏可操作 6.150 秒，实点后首次收到落锤结果 8.186 秒。观察 10.011 秒，控制台 error、页面异常、失败请求均为 0。[首屏](../build/game-forge/round-2/qa/supplement/smoke-ready.png) · [10 秒截图](../build/game-forge/round-2/qa/supplement/smoke-after-ten-seconds.png) · [日志](../build/game-forge/round-2/qa/supplement/results.json) |
| 全链路 | PASS | F01–F04、S00 均跑完，5/5 路线、30/30 检查、20/20 次确认前风险披露。32 组静态截图与同源探针逐像素一致，失败结算、重铸及安全避损符合基线。[失败结算](../build/game-forge/round-2/qa/full/F01-settlement.png) · [较安全结算](../build/game-forge/round-2/qa/full/S00-settlement.png) · [逐项日志](../build/game-forge/round-2/qa/full/results.json) |
| 60 秒持续交互 | PASS | 持续 61.839 秒、88 次真实点击、4 次重开，完成 2 条 F01 与 2 条 S00，共 6 个应有落锤结果。含重加载的最大输入间隔 5.362 秒。重复输入无额外判定，结算保持一致。[首轮结束](../build/game-forge/round-2/qa/supplement/pressure-first-run-ended.png) · [时长结束重开](../build/game-forge/round-2/qa/supplement/pressure-fresh-after-sixty-seconds.png) · [输入时序与控制台](../build/game-forge/round-2/qa/supplement/results.json) |
| 边界 | PASS | 320 × 480 完成超时、重试、连按、选暂定路线后回退、重铸和刷新。已确认路线在回退和重铸时保持，刷新清空四站选择。[路线保留](../build/game-forge/round-2/qa/supplement/boundary-route-preservation-narrow.png) · [窄屏刷新](../build/game-forge/round-2/qa/supplement/boundary-refresh-clears-narrow.png) · [边界日志](../build/game-forge/round-2/qa/supplement/results.json) |

专项额外使用带时间戳的 Chrome 实际渲染帧，并用普通截图对照淡出后的画面。初次并行执行的单张截图错过短暂火星。拆开执行后采集到实际帧，快速返回的画面也在自然结束前完成。原采集诊断留在 `build/game-forge/round-2/qa/target-initial-capture/` 和 `target-frame-capture/`，最终验收证据在 `target/`。未改动候选制品。

## [round-1] GF-010 · 窄屏首铸按钮独立验收（2026-11-30）

**PASS，专项和四类门禁全部通过。** Chrome `158.0.8127.37`、Playwright `1.65.1`。发行候选 `http://127.0.0.1:8765/gf010-final/www/release/` 的 PCK SHA-256 为 `ecba74a8a209d6e01c307634dc2e1f3043a1f25a26cbcf7539f20addb3c42b18`。仅用同源 `touch/` 只读探针定位画布和读状态，发行包同样收到实际点击，并独立记录日志和截图。[制品校验清单](../build/game-forge/round-1/qa/artifacts.sha256)

| 门禁 | 结论 | 观察结果和证据 |
| --- | --- | --- |
| GF-010 专项 | PASS | 在 320 × 480 从初始位置操作，无滚动。两次真实点击均在 (156, 425)。两个按钮的标签和边框完整、均与高亮窗口同屏，第二次点击在 2.499 秒得到一次「命中」。1280 × 800 的首屏 PNG 与基线逐字节相同。[窄屏基线](../build/game-forge/round-1/qa/target/narrow-baseline.png) · [新版首屏](../build/game-forge/round-1/qa/target/narrow-start.png) · [进行中](../build/game-forge/round-1/qa/target/narrow-active.png) · [命中结果](../build/game-forge/round-1/qa/target/narrow-result.png) · [桌面候选](../build/game-forge/round-1/qa/target/desktop-candidate.png) · [专项日志](../build/game-forge/round-1/qa/target/results.json) |
| 10 秒冒烟 | PASS | 首屏可操作 4.335 秒，收到首次真实落锤结果 6.028 秒。观察 10.011 秒，控制台 error、页面异常、失败请求均为 0。[首屏](../build/game-forge/round-1/qa/supplement/smoke-ready.png) · [10 秒截图](../build/game-forge/round-1/qa/supplement/smoke-after-ten-seconds.png) · [日志](../build/game-forge/round-1/qa/supplement/results.json) |
| 全链路 | PASS | F01–F04、S00 均跑完，5/5 路线、30/30 检查、20/20 次确认前风险披露。32 组静态截图与同源探针逐像素相同。四条失败路线各自正确结算且可重铸，安全路线保留避损提示。[结算](../build/game-forge/round-1/qa/full/F01-settlement.png) · [安全结算](../build/game-forge/round-1/qa/full/S00-settlement.png) · [逐项日志](../build/game-forge/round-1/qa/full/results.json) |
| 60 秒持续交互 | PASS | 持续 61.605 秒、200 次真实点击、9 次重开，完成 5 条 F01 与 4 条 S00，共 14 个预期落锤结果。最大输入间隔 1.853 秒，重复输入未额外产出，结算保持一致。[首轮结束](../build/game-forge/round-1/qa/supplement/pressure-first-run-ended.png) · [压力结束重开](../build/game-forge/round-1/qa/supplement/pressure-fresh-after-sixty-seconds.png) · [输入时序及控制台](../build/game-forge/round-1/qa/supplement/results.json) |
| 边界 | PASS | 320 × 480 的启动与后续滚动可达。6 秒超时判偏晚、可重试、没有派遣入口；连按落锤 6 次只产生一个结果。确认按钮连按、选暂定路线后回退、重铸均保持已确认路线；刷新清空四站选择。[超时](../build/game-forge/round-1/qa/supplement/boundary-timeout-narrow.png) · [路线保留](../build/game-forge/round-1/qa/supplement/boundary-route-preservation-narrow.png) · [刷新](../build/game-forge/round-1/qa/supplement/boundary-refresh-clears-narrow.png) · [输入时序及控制台](../build/game-forge/round-1/qa/supplement/results.json) |

专项与四类测试均用本地候选独立重跑，未发现失败用例。重跑脚本及证据位于工作副本的 `build/game-forge/round-1/qa/`。

## [round-0] GF-001 · 折锋谷四类基线实测（2026-11-30）

**PASS，四类门禁全部通过。** 本次用于验收现有候选包，开发迭代与连续通过轮次仍为 0。

- 运行目标为 `http://127.0.0.1:8764/narrative/www/release/`，由 Python HTTP 服务读取现有 Godot Web 候选包，仅监听本机。Chrome `158.0.8127.37`，Playwright `1.65.1`。桌面视口 1280 × 800，窄视口 320 × 480。使用实际画布点击、滚动和刷新。
- 发布 PCK SHA-256 `5d2b17e58dee2da6f6b7f6b7dfd202a34ec05d4227cc8afabfb69f657f064065` 与 [Wiki 给定候选](three-pillars-slices.md#02--任务叙事四站看到选择与后果)一致。核对当前工作副本与候选源工作副本中的项目配置、导出配置、场景、脚本、资产及 HTML，相关文件逐项一致。[制品校验清单](../build/game-forge/round-0/artifacts.sha256)
- 每类在无探针发行包和同源只读探针包分别打开浏览器上下文。探针用于定位 Godot 画布控件和观察权威路线快照，发行包同样收到真实输入并保存自身截图、日志。五路线稳定页面共 32 次截图逐像素相同。

| 类别 | 结论 | 观察结果和本轮证据 |
| --- | --- | --- |
| 冒烟 | PASS | 首屏可操作 2.934 秒，实际落锤结果 4.069 秒，观察满 10.009 秒。控制台 error、页面异常、失败请求均为 0。[首屏](../build/game-forge/round-0/supplement/smoke-ready.png) · [10 秒截图](../build/game-forge/round-0/supplement/smoke-after-ten-seconds.png) · [运行日志](../build/game-forge/round-0/supplement/run.log) |
| 全链路 | PASS | F01–F04、S00 均跑完，5/5 路线、30/30 检查、20/20 次确认前风险披露。四条失败分支指向各自高风险站点，只结算剑折断与阿禾轻伤返庄，均重铸结束后刷新回初始；S00 只提示避开指定损失。[失败结算](../build/game-forge/round-0/full/F01-settlement.png) · [较安全结算](../build/game-forge/round-0/full/S00-settlement.png) · [逐项日志](../build/game-forge/round-0/full/results.json) |
| 压力 | PASS | 持续 64.565 秒，220 次点击、10 次重开、最大输入间隔 1.794 秒。完成 5 条 F01 与 5 条 S00，共 15 个预期落锤结果；重复输入未产出额外判定，结算保持一致。[首轮结束](../build/game-forge/round-0/supplement/pressure-first-run-ended.png) · [压力结束重开](../build/game-forge/round-0/supplement/pressure-fresh-after-sixty-seconds.png) · [输入时序及控制台](../build/game-forge/round-0/supplement/results.json) |
| 边界 | PASS | 320 × 480 可滚动抵达关键按钮。6 秒超时判偏晚、可重试、没有派遣入口；对落锤连按 6 次只产生一个结果。确认按钮连按、选暂定路线后回退、重铸均保持已确认路线；刷新清空四站选择。[超时](../build/game-forge/round-0/supplement/boundary-timeout-narrow.png) · [路线保留](../build/game-forge/round-0/supplement/boundary-route-preservation-narrow.png) · [刷新](../build/game-forge/round-0/supplement/boundary-refresh-clears-narrow.png) · [输入时序及控制台](../build/game-forge/round-0/supplement/results.json) |

日志、截图和本轮可复现脚本位于本地工作副本的 `build/game-forge/round-0/`。两份脚本从同一只读本机服务地址取候选包。测试未发现失败用例，范围为本地 Web 候选的自动化验证。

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

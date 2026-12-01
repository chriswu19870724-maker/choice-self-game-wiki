# GAME_FORGE 调度约定

## 0. 全局上下文（所有 agent 共享，不可删改）

游戏概念：见项目仓库 https://github.com/chriswu19870724-maker/choice-self-game-wiki  
引擎/技术栈：Godot 4 GDScript  
仓库位置：./（灰盒骨架已可运行：npm run dev 可打开、核心循环可玩）  
终极目标：迭代为“可以做为正式上线的完整游戏版本”的试玩版

- R1 禁止引入新依赖 / 新构建步骤
- R2 禁止重写任何已通过验收的模块
- R3 每轮只改一个维度（一个 bug 或一个功能，不同时做）
- R4 不确定引擎 API 时，先查官方文档片段再写代码，禁止凭记忆调用
- R5 所有结论写入共享文件，禁止只留在聊天里

## 看板与判定

每次开工前读 [TASK_BOARD.md](TASK_BOARD.md) 全文和 [PROGRESS.md](PROGRESS.md) 最近三条。每轮按 P0、P1、P2 选择一项，只派一个执行角色。随后由独立 Tester 验收，证据写入 [TEST_REPORT.md](TEST_REPORT.md)。通过后提交并更新看板、进度及 [CHANGELOG.md](CHANGELOG.md)。

用户指定的四类测试保留在报告中。环境缺项、流程确实不存在或未执行时，报告保留具体阻塞，不能拿其他项目的测试、此前结果或部分证据代填 PASS。

停止条件为连续五轮 Tester 全部 PASS、无 P0/P1 bug 且 Balancer 认定可玩性达标，或累计 25 轮，或同一 bug 三轮 FAIL，或用户发送 STOP。接管与环境预检不计为通过轮次。

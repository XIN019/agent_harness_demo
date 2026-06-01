# Handoff

## 当前项目状态

本项目是一个最小版 Harness Engineer Demo，目标是把一个简单 Python 项目整理成 Agent 可见、可接手、可约束、可验证、可交接的工程系统。

当前 calculator 模块已经实现以下函数：

* `add(a, b)`
* `subtract(a, b)`
* `multiply(a, b)`
* `divide(a, b)`

对应测试已经写入 `tests/test_calculator.py`，并通过 `pytest` 验证。

## 当前项目结构

* `src/calculator.py`：calculator 模块代码
* `tests/test_calculator.py`：pytest 测试代码
* `run.sh`：统一运行入口
* `pytest.ini`：pytest 配置文件
* `README.md`：项目说明
* `docs/task.md`：当前任务说明
* `docs/rules.md`：项目执行规则
* `docs/completion_gate.md`：完成标准
* `docs/handoff.md`：交接记录
* `docs/feedback_log.md`：失败反馈与经验记录
* `logs/test.log`：最近一次测试日志

## 验证方式

在项目根目录运行：

```bash
./run.sh
```

该命令会自动执行 pytest 测试，并将结果保存到：

```text
logs/test.log
```

## 最近一次验证结果

当前项目已经通过基础测试。测试结果可通过以下命令查看：

```bash
cat logs/test.log
```

## 已完成内容

1. 完成基础 calculator 功能。
2. 完成 pytest 自动化测试。
3. 完成统一运行脚本 `run.sh`。
4. 完成测试日志保存机制。
5. 完成 README、任务文档、规则文档和 Completion Gate。
6. 初步形成 Agent-ready 项目结构。

## 后续可改进方向

1. 增加更多 calculator 功能，例如取模、幂运算、平方根等。
2. 为新增功能补充测试。
3. 在 `docs/feedback_log.md` 中持续记录错误、失败原因和修复经验。
4. 引入 Git 版本管理，记录每次修改。
5. 进一步添加 Agent instructions，让 Agent 更容易理解项目规则和执行流程。

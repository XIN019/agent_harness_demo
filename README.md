# Agent Harness Demo

这是一个用于练习 Harness Engineer 思路的 Python 小项目。

项目本身实现了一个简单的 calculator 模块，包括加法、减法、乘法和除法。项目重点不在功能复杂度，而在于学习如何把一个普通 Python 项目整理成 Agent 可见、可接手、可约束、可验证、可交接的工程系统。

## 项目目标

本项目用于练习以下能力：

1. 使用清晰的项目结构组织代码、测试、文档和日志。
2. 使用 `pytest` 对代码进行自动化测试。
3. 使用 `run.sh` 提供统一运行入口。
4. 使用 `docs/` 中的任务、规则、完成标准和交接文档，帮助 Agent 理解项目边界。
5. 使用 `logs/` 保存运行结果，让任务完成有证据可查。

## 项目结构

```text
agent_harness_demo/
├── README.md
├── run.sh
├── pytest.ini
├── src/
│   ├── __init__.py
│   └── calculator.py
├── tests/
│   └── test_calculator.py
├── docs/
│   ├── task.md
│   ├── rules.md
│   ├── completion_gate.md
│   ├── handoff.md
│   └── feedback_log.md
└── logs/
    └── test.log
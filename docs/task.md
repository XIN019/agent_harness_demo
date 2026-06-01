# 当前任务

## 任务名称

维护 calculator 模块，并保证项目可以被自动化测试验证。

## 任务背景

本项目是一个 Harness Engineer Demo，用于练习如何把普通 Python 项目整理成 Agent 可见、可接手、可约束、可验证、可交接的工程系统。

当前 calculator 模块包含以下函数：

- `add(a, b)`
- `subtract(a, b)`
- `multiply(a, b)`
- `divide(a, b)`

## 当前目标

1. 保持 calculator 模块的四则运算功能正确。
2. 为每个函数提供 pytest 测试。
3. 使用 `./run.sh` 作为统一验证入口。
4. 将测试结果保存到 `logs/test.log`。
5. 使用文档记录任务边界、完成标准、反馈日志和交接信息。

## 允许修改的文件

Agent 或开发者可以修改：

- `src/calculator.py`
- `tests/test_calculator.py`
- `README.md`
- `run.sh`
- `pytest.ini`
- `docs/`

## 不建议修改的内容

除非任务明确要求，否则不应修改：

- Python 系统环境
- 与当前任务无关的系统配置
- 无关目录
- 不相关的大规模项目结构

## 完成后必须执行

每次修改代码或测试后，必须在项目根目录运行：

```bash
./run.sh
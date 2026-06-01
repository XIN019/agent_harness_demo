# Feedback Log

本文件用于记录项目运行、测试和修改过程中出现的问题，以及对应的修复方式和后续经验规则。

目标不是简单记录错误，而是把错误转化为项目可以长期复用的经验规则。

---

## 记录 1：将 Python 代码输入到 Ubuntu 终端

### 问题现象

在 VS Code 终端中直接输入了 Python 测试代码，例如：

```python
import pytest
from src.calculator import add, subtract, multiply, divide
```

终端返回了类似错误：

```text
bash: syntax error near unexpected token `('
assert: command not found
```

### 原因分析

当前终端是 Ubuntu 的 bash 环境，只能输入 Linux 命令，例如：

```bash
ls
cd
mkdir
pytest
python3
```

Python 代码应该写入 `.py` 文件中，而不是直接输入 bash 终端。

### 修复方式

将测试代码写入：

```text
tests/test_calculator.py
```

然后在终端中运行：

```bash
pytest
```

### 经验规则

以后需要区分：

* `.py` 文件中写 Python 代码。
* 终端中输入 Linux 命令。
* 测试代码应写在 `tests/` 目录下，并通过 `pytest` 执行。

---

## 记录 2：系统中缺少 pip3

### 问题现象

运行：

```bash
pip3 install pytest
```

时提示：

```text
Command 'pip3' not found
```

### 原因分析

当前 Ubuntu 环境中尚未安装 Python 的 pip 包管理工具。

### 修复方式

先安装 pip3：

```bash
apt update
apt install python3-pip -y
```

然后安装 pytest：

```bash
pip3 install pytest
```

### 经验规则

新 Ubuntu 环境中运行 Python 项目前，应先检查：

```bash
python3 --version
pip3 --version
```

如果缺少 pip3，需要先安装 `python3-pip`。

---

## 记录 3：pytest 找不到 src 模块

### 问题现象

运行：

```bash
pytest
```

时出现错误：

```text
ModuleNotFoundError: No module named 'src'
```

### 原因分析

测试文件中使用了：

```python
from src.calculator import add, subtract, multiply, divide
```

但 pytest 运行时没有正确将项目根目录加入 Python 模块搜索路径，因此无法识别 `src` 模块。

### 修复方式

首先在 `src/` 目录下创建：

```text
src/__init__.py
```

然后创建 `pytest.ini`，写入：

```ini
[pytest]
pythonpath = .
```

其中 `pythonpath = .` 表示把当前项目根目录加入 Python 的模块搜索路径。

### 经验规则

当测试文件需要从 `src/` 导入模块时，项目应包含：

```text
src/__init__.py
pytest.ini
```

并在项目根目录运行测试命令。

---

## 当前经验总结

本项目当前形成了以下规则：

1. 修改代码后必须运行 `./run.sh`。
2. 不能只依靠主观判断任务完成，必须依靠测试结果。
3. 测试失败时，应先阅读终端输出和 `logs/test.log`。
4. 修复错误后，需要重新运行 `./run.sh`。
5. 遇到新的错误后，应将错误、原因、修复方式和经验规则记录到本文件。

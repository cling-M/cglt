# 🐱 cglt

在终端敲一下 `cglt`，随机出现一只粉色小猫咪和一句鼓励的话。

```
$ cglt

      /\_/\
     ( o.o )   喵～你来啦
      > ^ <

  💬 你已经撑过那么多难关了，这一关也可以的。
```

每次运行，猫咪的状态（8 种）和鼓励的话（15 句）都会随机变化。

---

## 需要

- **Python 3**
  - macOS / Linux：一般自带
  - Windows：需安装，下载时勾选 **Add Python to PATH**
    👉 https://www.python.org/downloads/

---

## 安装

### macOS / Linux（一行）

```bash
git clone https://github.com/cling-M/cglt.git && cd cglt && ./install.sh && source ~/.zshrc
```

> 用 bash 的把最后 `~/.zshrc` 换成 `~/.bash_profile`。
> 若提示 `permission denied`，先 `chmod +x install.sh` 再执行。

### Windows（一行）

```powershell
git clone https://github.com/cling-M/cglt.git; cd cglt; powershell -ExecutionPolicy Bypass -File .\install.ps1; . $PROFILE
```

> 需要先装 Python，并勾选 "Add Python to PATH"。

---

## 使用

```bash
cglt
```

就这一个命令，没有别的。

---

## 它做了什么

安装脚本不会污染系统，只做两件事：

1. 在 `~/.local/bin`（mac/Linux）或 PowerShell `$PROFILE`（Windows）里注册一个 `cglt` 命令；
2. 把 `cglt` 指向仓库里的 `cglt.py`，由 Python 执行。

卸载时删掉对应那一行即可，见下文。

---

## 卸载

### macOS / Linux

```bash
rm -f ~/.local/bin/cglt
```

然后编辑 `~/.zshrc`（或 `~/.bash_profile`），删掉含 `cglt` 的几行：

```bash
# cglt
export PATH="$HOME/.local/bin:$PATH"
```

### Windows

打开 PowerShell，编辑 `$PROFILE`：

```powershell
notepad $PROFILE
```

删掉含 `cglt` 的那行 `function cglt { ... }` 和 `# cglt` 注释即可。

---

## 常见问题

**Q：敲 `cglt` 提示 command not found？**
A：安装后需要让 PATH 生效。执行 `source ~/.zshrc`（或 `source ~/.bash_profile`），或直接重开一个终端窗口。

**Q：`./install.sh` 报 permission denied？**
A：先给执行权限：`chmod +x install.sh`，再 `./install.sh`。也可以直接用 `zsh install.sh` 跑。

**Q：Windows 报"无法加载文件，因为在此系统上禁止运行脚本"？**
A：用安装命令里的 `powershell -ExecutionPolicy Bypass -File .\install.ps1`，`-ExecutionPolicy Bypass` 只对这一次生效，不改系统设置。

**Q：Windows 没装 Python 能用吗？**
A：不能。cglt 依赖 Python 3，请先安装并勾选 Add to PATH。若不想装 Python，可等后续的免安装二进制版本。

**Q：猫咪不是粉色 / 颜色显示异常？**
A：cglt 使用 ANSI 256 色。绝大多数现代终端（Terminal.app、iTerm2、Windows Terminal、GNOME Terminal、VS Code 终端）都支持。极老的终端可能不支持彩色，会退化为普通文字。

**Q：可以自己加猫咪或鼓励的话吗？**
A：可以。编辑仓库里的 `cglt.py`，往 `CATS` 或 `QUOTES` 列表里加条目即可，欢迎 PR。

**Q：支持哪些平台？**
A：macOS、Linux、Windows（PowerShell）。核心是 Python 脚本，三平台通用。

---

## 仓库结构

```
cglt/
├── cglt.py       # 核心逻辑（三平台通用）
├── install.sh    # macOS / Linux 安装
├── install.ps1   # Windows 安装
└── README.md
```

---

## License
MIT License

Copyright (c) 2026 cling-M

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
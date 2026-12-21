# 中文学位论文写作 Skill

`thesis-writing` 是一个面向中文硕士、博士学位论文的 Codex Skill。可以直接粘贴一段文字让它修订，也可以在论文工程中用它梳理章节关系、核对实验结论、检查 LaTeX 文件。

## 主要功能

| 写作任务 | 可以得到什么 |
| --- | --- |
| 梳理研究主线 | 将总问题、各章要解决的问题和相应结果列在一起，指出重复内容和论证缺口 |
| 将已有成果整合为章节 | 区分共同背景与各章独有内容，组织章首动机、方法、实验和小结 |
| 撰写绪论与综述 | 按研究问题组织文献，说明不同方法的适用条件和仍待解决的问题 |
| 核对实验分析 | 检查比较条件、指标方向、单位和数值，指出哪些判断缺少实验支持 |
| 修订中文表达 | 明确主语与指代，统一术语和符号，保留原文的限定条件和结论强度 |
| 审校摘要与结论 | 逐项核对摘要、绪论、正文和结论，区分已经完成的工作和后续计划 |
| 检查格式与 LaTeX 工程 | 依据用户提供的规范审阅，查找缺失文件，统计图表和公式环境，按需检查交叉引用 |

## 安装

### 方法一　在 Codex 中安装

1. 打开仓库中的 [thesis-writing 文件夹](thesis-writing)，复制浏览器地址栏里的完整网址。
2. 在 Codex 中粘贴下面的指令，将最后一行换成刚才复制的网址。

```text
$skill-installer 请从下面的 GitHub 目录安装 thesis-writing。
<粘贴文件夹网址>
```

3. 安装完成后，新建一个 Codex 对话，输入 `$thesis-writing`。若列表尚未更新，重启 Codex 后再试。

### 方法二　手动安装

1. 在仓库首页选择 **Code → Download ZIP**，解压下载的文件。
2. 将包含 `SKILL.md` 的整个 `thesis-writing` 文件夹复制到下表中的目录。若已设置 `CODEX_HOME`，则复制到该目录下的 `skills` 文件夹。
3. 如果已经存在同名文件夹，先备份本地修改。安装后确认 `SKILL.md` 的位置与下表一致。

| 系统 | 安装后的文件位置 |
| --- | --- |
| Windows | `%USERPROFILE%\.codex\skills\thesis-writing\SKILL.md` |
| macOS 或 Linux | `~/.codex/skills/thesis-writing/SKILL.md` |

使用远程开发环境时，将 Skill 安装到实际运行 Codex 的环境中。

## 第一次使用

安装后，先在新对话中发送下面的指令。能列出检查项目，就说明 Codex 已读取随附资料。

```text
$thesis-writing 请读取通用审校清单，说明 TH-08 和 TH-09 分别核对什么。不要修改文件。
```

### 梳理章节关系

```text
$thesis-writing 请阅读目录、绪论和各章小结。按章节列出研究问题、
采用的方法和能够支持结论的材料。标出重复内容和缺少过渡的地方，先给建议。
```

### 修订段落

```text
$thesis-writing 请修订下面的段落，保留术语、数值和限定条件。
先给可直接使用的修订稿，再简要解释影响原意的修改。
```

将待修订的文字接在指令后面即可。

### 检查 LaTeX 工程

```text
$thesis-writing 请从 main.tex 开始，只读检查章节文件是否齐全。
按文件列出发现的问题和位置，不运行编译，不改动源文件。
```

## 环境与检查范围

中文写作和文本审校只需安装本 Skill。使用 [LaTeX 检查脚本](thesis-writing/scripts/Get-ThesisOverview.ps1) 需要 PowerShell 7。基础模式无需 Python 或 TeX 发行版。扩展模式另需 Python 和兼容的 `latex-thesis-zh` 脚本，详见[运行方法与参数](thesis-writing/references/checks.md)。

[通用审校清单](thesis-writing/references/review.md) 包含 16 项检查。涉及篇幅、字体、引文格式等具体要求时，请提供适用的学校或学院规范。需要核对分页、页眉和图表位置时，请提供编译后的文件。

## 进一步阅读

- [Skill 工作流程](thesis-writing/SKILL.md)
- [研究主线与章节分工](thesis-writing/references/project.md)
- [通用审校清单](thesis-writing/references/review.md)
- [LaTeX 工程检查](thesis-writing/references/checks.md)

# 中文学位论文写作 Skill

`thesis-writing` 适用于 **Codex、Claude Code 和 Claude.ai**。可用于梳理中文硕士、博士学位论文的研究主线，整合已有成果，撰写实验分析和修订中文表达。

默认从作者视角写作，直接给出可用于正文的段落。用具体的实验条件和数据说明发现，避免预设质疑、反复辩解或在段末追加免责声明。需要确认的事实在对话中单独沟通。只有明确要求评阅时，才另列评阅意见。

**[下载 thesis-writing.zip](./thesis-writing.zip)** · [安装方法](#安装) · [使用示例](#使用示例)

## 主要功能

| 写作任务 | 可以得到什么 |
| --- | --- |
| 梳理研究主线 | 围绕总问题组织各章研究内容，写清章节之间的联系和各自的贡献 |
| 将已有成果整合为章节 | 区分共同背景与各章独有内容，组织章首动机、方法、实验和小结 |
| 撰写绪论与综述 | 按研究问题组织文献，说明不同方法的适用条件和仍待解决的问题 |
| 撰写实验结果与分析 | 结合图表和对照条件，描述关键指标的变化，解释实验结果及其对研究问题的意义 |
| 修订中文表达 | 明确主语与指代，统一术语和符号，保留原文的限定条件和结论强度 |
| 审校摘要与结论 | 逐项核对摘要、绪论、正文和结论，区分已经完成的工作和后续计划 |
| 检查格式与 LaTeX 工程 | 依据用户提供的规范审阅，查找缺失文件，统计图表和公式环境，按需检查交叉引用 |

## 安装

选择自己使用的平台即可。仓库提供的 [thesis-writing.zip](./thesis-writing.zip) 只包含技能文件夹。点击文件页面的 **Download raw file** 即可下载。

### Claude.ai

1. 下载 `thesis-writing.zip`，保持压缩状态。请使用上面的专用安装包，仓库首页的 **Code → Download ZIP** 会多出一层目录。
2. 在侧栏打开 **Plugins → Add → Upload plugin**，选择安装包。若界面显示 **Customize**，请进入 **Customize → Skills → + → Create skill → Upload a skill**。
3. 在列表中确认已启用该技能。新建对话，上传或粘贴写作材料，然后说明要完成的任务。

参见 [Claude 自定义技能安装说明](https://support.claude.com/en/articles/12512180-use-skills-in-claude)。

### Claude Code

解压安装包，将整个 `thesis-writing` 文件夹复制到以下位置之一。路径中的 `~` 表示当前用户的主目录。

| 生效范围 | 安装后的入口文件 |
| --- | --- |
| 个人使用，所有项目可用 | `~/.claude/skills/thesis-writing/SKILL.md` |
| 仅当前项目 | `项目根目录/.claude/skills/thesis-writing/SKILL.md` |

在 Claude Code 中输入 `/thesis-writing`，后面接具体写作要求。参见 [Claude Code 技能文档](https://code.claude.com/docs/en/skills)。

### Codex

**自动安装**　打开 [thesis-writing 文件夹](thesis-writing)，复制完整网址。在 Codex 中发送以下指令，将最后一行替换为刚才复制的网址。

```text
$skill-installer 请从下面的 GitHub 目录安装 thesis-writing。
<粘贴文件夹网址>
```

**手动安装**　解压安装包，将整个 `thesis-writing` 文件夹复制到 `~/.codex/skills/`。已设置 `CODEX_HOME` 时，复制到该目录下的 `skills` 文件夹。安装后新建对话，输入 `$thesis-writing`。

使用远程开发环境时，将技能安装到实际运行 Codex 或 Claude Code 的环境中。若安装目录中已有同名文件夹，请先备份本地修改。

## 使用示例

以下示例适用于三个平台。Claude.ai 可直接发送示例中的文字。Claude Code 可在开头加 `/thesis-writing`，Codex 可在开头加 `$thesis-writing`。

### 撰写实验分析

```text
请使用 thesis-writing，根据我提供的实验表格和本章研究目标撰写结果分析。
先说明比较条件，再选取关键数据解释主要发现及其意义。直接给出正文。
```

### 衔接章节

```text
请阅读目录、绪论和各章小结，围绕全文研究目标改写本章结尾，
用本章的主要发现自然引出下一章的研究问题。
```

### 修订中文表达

```text
请修订下面的段落，保留术语、数值和限定条件。
理顺句子之间的因果关系，只输出可以直接使用的修订稿。
```

### 检查 LaTeX 工程

```text
请从 main.tex 开始，只读检查章节文件是否齐全。
在对话中列出文件位置，不运行编译，不改动源文件。
```

## 环境与检查范围

中文写作和文本审校只需安装本 Skill。使用 [LaTeX 检查脚本](thesis-writing/scripts/Get-ThesisOverview.ps1) 需要 PowerShell 7。基础模式无需 Python 或 TeX 发行版。扩展模式另需 Python 和兼容的 `latex-thesis-zh` 脚本，详见[运行方法与参数](thesis-writing/references/checks.md)。

[通用审校清单](thesis-writing/references/review.md) 包含 16 项检查。涉及篇幅、字体、引文格式等具体要求时，请提供适用的学校或学院规范。需要核对分页、页眉和图表位置时，请提供编译后的文件。

## 进一步阅读

- [Skill 工作流程](thesis-writing/SKILL.md)
- [研究主线与章节分工](thesis-writing/references/project.md)
- [通用审校清单](thesis-writing/references/review.md)
- [LaTeX 工程检查](thesis-writing/references/checks.md)

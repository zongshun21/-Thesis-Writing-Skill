# LaTeX 工程检查

只检查文字时直接读原文。需要梳理多文件工程时，先确认主文件，再用 PowerShell 7 运行 [Get-ThesisOverview.ps1](../scripts/Get-ThesisOverview.ps1)。下面的示例从论文工程根目录执行，假定主文件名为 `main.tex`。在 Claude.ai 或其他无法运行 PowerShell 的环境中，直接阅读用户提供的源文件，按实际可见的内容进行核对。

## 基础检查

根据安装方式设置 `$tool`，选择下面对应的一种即可。

**Codex 个人安装**

```powershell
$codexHome = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME '.codex' }
$tool = Join-Path $codexHome 'skills/thesis-writing/scripts/Get-ThesisOverview.ps1'
```

**Claude Code 个人安装**

```powershell
$tool = Join-Path $HOME '.claude/skills/thesis-writing/scripts/Get-ThesisOverview.ps1'
```

**Claude Code 项目安装**（在项目根目录运行）

```powershell
$tool = Join-Path $PWD '.claude/skills/thesis-writing/scripts/Get-ThesisOverview.ps1'
```

设置路径后，执行以下命令。

```powershell
$report = & $tool -MainTex '.\main.tex'
$report.Chapters | Format-Table -AutoSize
$report.MissingFiles
```

脚本读取本地文件，不改写源文，不触发编译。主文件和以它所在目录为起点的 `\input{...}`、`\include{...}` 路径按文件去重。`IncludedFiles` 包括主文件和被引用但缺失的文件。基础扫描忽略绝对路径和动态宏路径，遇到越出主目录的相对路径时发出提示并跳过。只对可信的本地工程运行脚本。

- `Chapters` 按文件列出识别到的章标题或图、表、公式环境。同一文件中多个章标题合并显示，子文件的计数单独列出。
- `ProseLines` 只统计以中文汉字、中文左引号或中文左括号起始的正文行，不能用来计算字数或判断写作进度。
- 只识别常见的行首命令。表格环境包括续表，公式统计覆盖 `equation` 与 `equation*`。自定义宏、条件分支、逐字环境、嵌套标题及其他公式环境需要结合源码复核。

## 可选的扩展检查

扩展模式调用相邻技能 `latex-thesis-zh` 的 `scripts/check_spec.py` 和 `scripts/check_references.py`。这两个脚本须支持 JSON 输出，规范检查脚本还须支持 `--spec-file` 和 `--degree`。使用前核对扩展来源、脚本和依赖。基础模式和中文写作无需安装该扩展。

准备好上述脚本和 Python 环境后，沿用前面的 `$tool`。硕士使用 `master`，博士使用 `doctor`。已用 Python 3.12 测试。若默认的 `python` 指向其他环境，用 `-PythonPath` 指定解释器路径。

```powershell
$report = & $tool -MainTex '.\main.tex' -Extended -Degree master -Details
$report.ReviewDetails | Select-Object id, status, requirement, basis
$report.ReferenceDetails | Select-Object file, line, severity, message
```

默认读取[通用审校清单](review.md)。可用 `-SpecFile` 指定采用同一表格格式的本地清单。省略 `-Details` 时，扩展检查只返回汇总。校规中有关版面、页码和装订的要求应查看编译结果或印刷样本。

## 复核结果

- 遇到未定义引用，先查源文件中的标签和引用，再检查编译日志，区分标签拼写问题、宏生成的标签和需要再次编译的情况。
- 图表先查正文指向、题注和分组，再核对表头、单位、比较对象与数值。续表和跨页图表结合实际版面判断。
- 文献条目按正文实际引用统计。文献库中的记录总数不能直接用于判断是否符合要求。
- 只读审阅不运行构建脚本。需要编译时先查明工程使用的构建方式，再核对退出状态、日志、修改区域及相关交叉引用。报告实际检查范围。

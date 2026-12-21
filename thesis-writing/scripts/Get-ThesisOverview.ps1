#requires -Version 7.0
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$MainTex,
    [switch]$Extended,
    [ValidateSet('master','doctor')][string]$Degree,
    [string]$SpecFile = (Join-Path $PSScriptRoot '..\references\review.md'),
    [string]$PythonPath = 'python',
    [switch]$Details
)
$ErrorActionPreference = 'Stop'
$skill = Split-Path -Parent $PSScriptRoot
$skills = Split-Path -Parent $skill
$entry = (Get-Item -LiteralPath $MainTex -ErrorAction Stop).FullName
if ([IO.Path]::GetExtension($entry) -ne '.tex') { throw '请指定论文的主 .tex 文件。' }
$root = Split-Path -Parent $entry
$modules = Join-Path $skills 'latex-thesis-zh\scripts'
function Read-ThesisCheck {
    param([string]$ModuleName, [string[]]$Options = @())
    $tool = Join-Path $modules $ModuleName
    $output = & $PythonPath -B -X utf8 $tool $entry @Options --json
    $code = $LASTEXITCODE
    if ($code -notin @(0,1) -or -not $output) { throw "$ModuleName 未能返回结果，退出码 $code。" }
    $raw = $output -join [Environment]::NewLine
    try { return ($raw | ConvertFrom-Json -Depth 70 -ErrorAction Stop) }
    catch { throw "$ModuleName 未返回有效的 JSON，退出码 $code。" }
}
function Get-ThesisFiles {
    $pending = [Collections.Generic.Stack[string]]::new()
    $seen = [Collections.Generic.HashSet[string]]::new(
        $(if ($IsWindows) { [StringComparer]::OrdinalIgnoreCase } else { [StringComparer]::Ordinal })
    )
    $pending.Push($entry)
    while ($pending.Count) {
        $path = $pending.Pop()
        if (!$seen.Add($path)) { continue }
        $relative = [IO.Path]::GetRelativePath($root, $path)
        if ($relative -match '^\.\.([\\/]|$)' -or [IO.Path]::IsPathRooted($relative)) {
            Write-Warning "已跳过工程目录以外的文件 $relative"
            continue
        }
        $exists = [IO.File]::Exists($path)
        [pscustomobject]@{ file = $relative; exists = $exists }
        if (!$exists) { continue }
        $text = [IO.File]::ReadAllText($path) -replace '(?m)(?<!\\)%.*$', ''
        $includes = [regex]::Matches($text, '\\(?:include|input)\s*\{([^{}\\#\r\n]+)\}')
        for ($i = $includes.Count - 1; $i -ge 0; $i--) {
            $name = $includes[$i].Groups[1].Value.Trim()
            if (!$name -or [IO.Path]::IsPathRooted($name)) { continue }
            if (![IO.Path]::HasExtension($name)) { $name += '.tex' }
            if ([IO.Path]::GetExtension($name) -ne '.tex') { continue }
            $pending.Push([IO.Path]::GetFullPath($name, $root))
        }
    }
}
$tree = @{ structure = @(Get-ThesisFiles) }
if ($Extended) {
    if (!$Degree) { throw '扩展检查须用 -Degree 指定 master 或 doctor。' }
    $spec = (Get-Item -LiteralPath $SpecFile).FullName
    foreach ($name in 'check_spec.py', 'check_references.py') {
        if (!(Test-Path -LiteralPath (Join-Path $modules $name) -PathType Leaf)) {
            throw "未找到 $name。请安装相邻的 latex-thesis-zh 技能，或省略 -Extended 进行基础检查。"
        }
    }
    $checks = Read-ThesisCheck 'check_spec.py' @('--spec-file', $spec, '--degree', $Degree)
    $references = @(Read-ThesisCheck 'check_references.py')
    if (!$checks.items -or $checks.degree -ne $Degree) { throw '请检查主文件和校规清单。' }
}
$chapters = foreach ($item in $tree.structure) {
    if (!$item.exists) { continue }
    $file = Join-Path $root $item.file
    $lines = [IO.File]::ReadAllLines($file)
    $chap = $lines | Where-Object { $_ -match '^\s*\\chapter\*?(?:\[[^\]]*\])?\{' }
    if (!$chap -and !($lines -match '^\s*\\begin\{(figure\*?|table\*?|equation\*?)\}')) { continue }
    $titles = foreach ($line in $chap) {
        if ($line -match '^\s*\\chapter\*?(?:\[[^\]]*\])?\{([^}]+)\}') {
            $Matches[1]
        }
    }
    $body = $lines | Where-Object { $_ -notmatch '^\s*%' }
    [pscustomobject]@{
        File = $item.file
        Title = $titles -join ' / '
        ProseLines = @($body | Where-Object { $_ -match '^\s*[\u4e00-\u9fff“（]' }).Count
        Figures = @($body | Where-Object { $_ -match '^\s*\\begin\{figure\*?\}' }).Count
        TableEnvironments = @($body | Where-Object { $_ -match '^\s*\\begin\{table\*?\}' }).Count
        ContinuedTables = @($body | Where-Object { $_ -match '^\s*\\ContinuedFloat\b' }).Count
        Equations = @($body | Where-Object { $_ -match '^\s*\\begin\{equation\*?\}' }).Count
    }
}
$summary = [ordered]@{
    Entry = $entry
    Extended = [bool]$Extended
    IncludedFiles = @($tree.structure).Count
    MissingFiles = @($tree.structure | Where-Object { !$_.exists } | ForEach-Object file)
    Chapters = @($chapters)
    Note = '只读初查。正文行仅统计以中文、左引号或左括号开始的行，不能判断章节是否完成。表格环境含续表。按文件统计，嵌套文件单独处理。'
}
if ($Extended) {
    $summary['CrossReferenceFindings'] = @($references | Group-Object severity | Select-Object Name, Count)
    $summary['ReviewItems'] = @($checks.items).Count
    $summary['ReviewScreening'] = $checks.summary
    if ($Details) {
        $summary['ReviewDetails'] = @($checks.items)
        $summary['ReferenceDetails'] = $references
    }
}
[pscustomobject]$summary

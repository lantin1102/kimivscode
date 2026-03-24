# Skill Repository 安装脚本 (PowerShell)
# 支持 Claude Code 和 Kimi Code CLI

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$SkillsDir = Join-Path $ScriptDir "skills"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Skill Repository 安装器" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 选择安装目标
Write-Host "选择安装目标:" -ForegroundColor Yellow
Write-Host "  1) Claude Code"
Write-Host "  2) Kimi Code CLI"
Write-Host "  3) 项目级安装 (.\skills\)"
Write-Host ""

$choice = Read-Host "请输入选项 [1-3]"

switch ($choice) {
    "1" { $Target = "claude" }
    "2" { $Target = "kimi" }
    "3" { $Target = "project" }
    default { 
        Write-Host "无效选项" -ForegroundColor Red
        exit 1
    }
}

# 确定安装路径
switch ($Target) {
    "claude" {
        $InstallPath = "$env:USERPROFILE\.claude\skills"
    }
    "kimi" {
        if (Test-Path "$env:USERPROFILE\.config\agents") {
            $InstallPath = "$env:USERPROFILE\.config\agents\skills"
        } else {
            $InstallPath = "$env:USERPROFILE\.kimi\skills"
        }
    }
    "project" {
        $InstallPath = ".\skills"
    }
}

# 自定义路径
$customPath = Read-Host "安装路径 [$InstallPath]"
if ($customPath) {
    $InstallPath = $customPath
}

# 创建目录
New-Item -ItemType Directory -Force -Path $InstallPath | Out-Null

Write-Host ""
Write-Host "安装到: $InstallPath" -ForegroundColor Yellow
Write-Host ""

# 安装所有 skills
Write-Host "发现以下 skills:" -ForegroundColor Green

Get-ChildItem $SkillsDir -Directory | ForEach-Object {
    $SkillName = $_.Name
    $SourcePath = $_.FullName
    $TargetPath = Join-Path $InstallPath $SkillName
    
    Write-Host "安装: $SkillName" -ForegroundColor Yellow
    
    # 如果已存在，删除
    if (Test-Path $TargetPath) {
        Write-Host "  已存在，覆盖中..." -ForegroundColor DarkYellow
        Remove-Item $TargetPath -Recurse -Force
    }
    
    # 复制
    Copy-Item $SourcePath $TargetPath -Recurse
    Write-Host "  ✓ 安装完成" -ForegroundColor Green
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "安装完成！" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

if ($Target -eq "project") {
    Write-Host "提示: 记得将 skills/ 提交到 git:" -ForegroundColor Yellow
    Write-Host "  git add skills/"
    Write-Host "  git commit -m '添加 skills'"
}

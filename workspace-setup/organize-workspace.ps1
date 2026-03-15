# ═══════════════════════════════════════════════════════════════
# WORKSPACE ORGANIZATION SCRIPT
# Run in PowerShell as your normal user (NOT as Admin)
# ═══════════════════════════════════════════════════════════════

$ErrorActionPreference = "Stop"
$User = "C:\Users\chanw"
$WS = "$User\Workspace"
$moveCount = 0
$folderCount = 0

Write-Host "`n=== PHASE 1: Creating Workspace structure ===" -ForegroundColor Cyan

$folders = @(
    "$WS\01-MSc-Finance\coursework",
    "$WS\01-MSc-Finance\scripts",
    "$WS\01-MSc-Finance\data",
    "$WS\02-Projects\worldmonitor",
    "$WS\02-Projects\shopify-ai-operator",
    "$WS\02-Projects\shopseja",
    "$WS\03-Tools\ai-agents",
    "$WS\03-Tools\automation",
    "$WS\04-Resources\credentials",
    "$WS\04-Resources\templates",
    "$WS\05-Archive\installers",
    "$WS\05-Archive\old-downloads"
)

foreach ($f in $folders) {
    if (!(Test-Path $f)) {
        New-Item -ItemType Directory -Path $f -Force | Out-Null
        $folderCount++
        Write-Host "  Created: $f" -ForegroundColor Green
    } else {
        Write-Host "  Exists:  $f" -ForegroundColor Yellow
    }
}

Write-Host "`n=== PHASE 2: Moving files ===" -ForegroundColor Cyan

function Move-Safe {
    param([string]$Source, [string]$Dest)
    if (Test-Path $Source) {
        $destDir = Split-Path $Dest -Parent
        if (!(Test-Path $destDir)) { New-Item -ItemType Directory -Path $destDir -Force | Out-Null }
        Move-Item -Path $Source -Destination $Dest -Force
        $script:moveCount++
        Write-Host "  Moved: $(Split-Path $Source -Leaf)" -ForegroundColor Green
    } else {
        Write-Host "  Skip (not found): $Source" -ForegroundColor DarkGray
    }
}

function Move-SafeFolder {
    param([string]$Source, [string]$Dest)
    if (Test-Path $Source) {
        if (Test-Path $Dest) {
            # Merge contents
            Get-ChildItem -Path $Source -Force | ForEach-Object {
                Move-Item -Path $_.FullName -Destination $Dest -Force
                $script:moveCount++
            }
            Remove-Item -Path $Source -Force -Recurse -ErrorAction SilentlyContinue
        } else {
            Move-Item -Path $Source -Destination $Dest -Force
            $script:moveCount++
        }
        Write-Host "  Moved folder: $(Split-Path $Source -Leaf)" -ForegroundColor Green
    } else {
        Write-Host "  Skip folder (not found): $Source" -ForegroundColor DarkGray
    }
}

# --- MSc Finance: Coursework (from home) ---
Write-Host "`n  [MSc Finance - Coursework]" -ForegroundColor White
$courseworkFiles = @("assignment_text.txt", "lecture4_text.txt", "template_structure.txt", "w4_lecture.txt")
foreach ($f in $courseworkFiles) {
    Move-Safe "$User\$f" "$WS\01-MSc-Finance\coursework\$f"
}

# --- MSc Finance: Scripts (from home) ---
Write-Host "`n  [MSc Finance - Scripts]" -ForegroundColor White
$scriptFiles = @(
    "build_q3_correct.py", "build_q3_formulas.py", "check_q3.py",
    "copy_chart.py", "copy_q3.py", "explore_data.py", "explore_template.py",
    "fix_q3.py", "ns_q3.py", "q3_nelson_siegel.py", "read_chart.py",
    "read_lecture.py", "read_pdf.py", "read_w4.py", "read_w4_pptx.py",
    "read_configs.js"
)
foreach ($f in $scriptFiles) {
    Move-Safe "$User\$f" "$WS\01-MSc-Finance\scripts\$f"
}

# --- MSc Finance: Data (from home) ---
Write-Host "`n  [MSc Finance - Data]" -ForegroundColor White
Move-Safe "$User\ia_data.xlsx" "$WS\01-MSc-Finance\data\ia_data.xlsx"
Move-Safe "$User\Q3_chart.png" "$WS\01-MSc-Finance\data\Q3_chart.png"

# --- MSc Finance: Data (from Desktop) ---
Write-Host "`n  [MSc Finance - Data from Desktop]" -ForegroundColor White
Move-Safe "$User\Desktop\Week9_Q3_Final.xlsx" "$WS\01-MSc-Finance\data\Week9_Q3_Final.xlsx"
Move-Safe "$User\Desktop\Week9_Q3_Formulas.xlsx" "$WS\01-MSc-Finance\data\Week9_Q3_Formulas.xlsx"

# --- MSc Finance: Coursework (from Downloads) ---
Write-Host "`n  [MSc Finance - Coursework from Downloads]" -ForegroundColor White
Move-Safe "$User\Downloads\Individual assignment.docx" "$WS\01-MSc-Finance\coursework\Individual assignment.docx"

# --- Projects ---
Write-Host "`n  [Projects]" -ForegroundColor White
Move-SafeFolder "$User\worldmonitor" "$WS\02-Projects\worldmonitor"
Move-SafeFolder "$User\Desktop\shopify-ai-operator" "$WS\02-Projects\shopify-ai-operator"

# --- Tools (from home) ---
Write-Host "`n  [Tools]" -ForegroundColor White
$toolFiles = @("pip_uv.txt", "uv_test.txt", "py_test.txt", "mumu_boot.txt")
foreach ($f in $toolFiles) {
    Move-Safe "$User\$f" "$WS\03-Tools\$f"
}

# --- AI Agents (from Downloads) ---
Write-Host "`n  [AI Agents]" -ForegroundColor White
Move-Safe "$User\Downloads\claude-code-autonomous-bootstrap.md" "$WS\03-Tools\ai-agents\claude-code-autonomous-bootstrap.md"

# --- Credentials (from Downloads) ---
Write-Host "`n  [Credentials]" -ForegroundColor White
Move-Safe "$User\Downloads\credentials.json" "$WS\04-Resources\credentials\credentials.json"
Move-Safe "$User\Downloads\credentials (1).json" "$WS\04-Resources\credentials\credentials-backup.json"

# --- Archive: Installers (from Downloads) ---
Write-Host "`n  [Archive - Installers]" -ForegroundColor White
$installers = @(
    "BlueStacksInstaller_5.22.167.1006_native_547a86a9f1c626eedd12cdcd8e1d48c0_MTsxNQ==.exe",
    "ldplayer9_ld_112_ld.exe",
    "Trae-Setup-x64.exe",
    "World.Monitor_2.5.23_x64-setup.exe",
    "ZXKTSetup.exe"
)
foreach ($f in $installers) {
    Move-Safe "$User\Downloads\$f" "$WS\05-Archive\installers\$f"
}
Move-SafeFolder "$User\Downloads\zxkt_install" "$WS\05-Archive\installers\zxkt_install"

# --- Archive: Old Downloads ---
Write-Host "`n  [Archive - Old Downloads]" -ForegroundColor White
Move-Safe "$User\Downloads\worldmonitor-main.zip" "$WS\05-Archive\old-downloads\worldmonitor-main.zip"
$msiLogs = @("msi_install.log", "msi_install2.log", "msi_install3.log", "msi_install4.log")
foreach ($f in $msiLogs) {
    Move-Safe "$User\Downloads\$f" "$WS\05-Archive\old-downloads\$f"
}

# ═══════════════════════════════════════════
# PHASE 3: Desktop Shortcut
# ═══════════════════════════════════════════
Write-Host "`n=== PHASE 3: Creating Desktop shortcut ===" -ForegroundColor Cyan
$WshShell = New-Object -ComObject WScript.Shell
$Shortcut = $WshShell.CreateShortcut("$User\Desktop\Workspace.lnk")
$Shortcut.TargetPath = $WS
$Shortcut.IconLocation = "shell32.dll,3"
$Shortcut.Description = "Unified Workspace - All Projects & Files"
$Shortcut.Save()
Write-Host "  Created: Desktop\Workspace.lnk" -ForegroundColor Green

# ═══════════════════════════════════════════
# PHASE 4: Update CLAUDE.md
# ═══════════════════════════════════════════
Write-Host "`n=== PHASE 4: Updating CLAUDE.md ===" -ForegroundColor Cyan
$claudeMdPath = "$User\.claude\CLAUDE.md"
if (Test-Path $claudeMdPath) {
    $appendText = @"

## Toolkit Reference
- Full toolkit manifest: ``C:\Users\chanw\Workspace\TOOLKIT.md``
- Read TOOLKIT.md before starting any project to know what tools are available
- Read the project's CLAUDE.md before starting work on any specific project
"@
    $existing = Get-Content $claudeMdPath -Raw
    if ($existing -notmatch "Toolkit Reference") {
        Add-Content -Path $claudeMdPath -Value $appendText
        Write-Host "  Appended toolkit reference to CLAUDE.md" -ForegroundColor Green
    } else {
        Write-Host "  CLAUDE.md already has toolkit reference" -ForegroundColor Yellow
    }
} else {
    Write-Host "  CLAUDE.md not found at $claudeMdPath — skipped" -ForegroundColor Yellow
}

# ═══════════════════════════════════════════
# SUMMARY
# ═══════════════════════════════════════════
Write-Host "`n" -NoNewline
Write-Host "═══════════════════════════════════════════" -ForegroundColor Green
Write-Host " ORGANIZATION COMPLETE" -ForegroundColor Green
Write-Host "═══════════════════════════════════════════" -ForegroundColor Green
Write-Host ""
Write-Host "  Files moved:        $moveCount"
Write-Host "  Folders created:    $folderCount"
Write-Host "  TOOLKIT.md:         $WS\TOOLKIT.md"
Write-Host "  README.md:          $WS\README.md"
Write-Host "  CLAUDE.md:          Updated with toolkit reference"
Write-Host "  Desktop shortcut:   Workspace.lnk"
Write-Host ""

# Print tree
Write-Host "  Workspace tree:" -ForegroundColor Cyan
if (Get-Command tree -ErrorAction SilentlyContinue) {
    tree $WS /F /A 2>$null | Select-Object -First 50
} else {
    Get-ChildItem $WS -Recurse -Depth 2 -Name | ForEach-Object { Write-Host "    $_" }
}

Write-Host ""
Write-Host "  SECURITY WARNING:" -ForegroundColor Red
Write-Host "  credentials.json files moved to Workspace/04-Resources/credentials/." -ForegroundColor Red
Write-Host "  These should NOT be committed to any git repo." -ForegroundColor Red
Write-Host "  Rotate these keys if they've been exposed publicly." -ForegroundColor Red
Write-Host ""
Write-Host "  NEXT STEPS FOR LUSHI:" -ForegroundColor Yellow
Write-Host "  1. Verify all files landed correctly"
Write-Host "  2. Open TOOLKIT.md and confirm all tools are accurate"
Write-Host "  3. Test: run /commit in a project to confirm plugins work"
Write-Host "  4. From now on: zero files in home directory root - everything goes in Workspace"
Write-Host ""

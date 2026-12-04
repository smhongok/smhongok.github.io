param([switch]$Preview)

# From the repository root: powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\build-cv.ps1
$ErrorActionPreference = 'Stop'
$projectRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$miktexBin = Join-Path $env:LOCALAPPDATA 'Programs\MiKTeX\miktex\bin\x64'
$engine = Get-Command pdflatex -ErrorAction SilentlyContinue
if (-not $engine -and (Test-Path (Join-Path $miktexBin 'pdflatex.exe'))) {
    $enginePath = Join-Path $miktexBin 'pdflatex.exe'
} elseif ($engine) {
    $enginePath = $engine.Source
} else {
    throw 'pdflatex was not found. Install MiKTeX or TeX Live and add pdflatex to PATH.'
}

# Let MiKTeX fetch packages used by this CV when they are missing.
$initexmf = Get-Command initexmf -ErrorAction SilentlyContinue
if (-not $initexmf -and (Test-Path (Join-Path $miktexBin 'initexmf.exe'))) {
    $initexmfPath = Join-Path $miktexBin 'initexmf.exe'
} elseif ($initexmf) {
    $initexmfPath = $initexmf.Source
}
if ($initexmfPath) {
    & $initexmfPath '--set-config-value=[MPM]AutoInstall=1'
    if ($LASTEXITCODE -ne 0) { throw 'Could not enable MiKTeX package installation.' }
}

$buildDir = Join-Path $projectRoot 'tmp\pdfs\cv'
New-Item -ItemType Directory -Force $buildDir | Out-Null
Push-Location $projectRoot
try {
    for ($pass = 1; $pass -le 2; $pass++) {
        $buildLog = Join-Path $buildDir "pdflatex-pass-$pass.log"
        $previousErrorActionPreference = $ErrorActionPreference
        $ErrorActionPreference = 'Continue'
        & $enginePath '-interaction=nonstopmode' '-halt-on-error' '-file-line-error' "-output-directory=$buildDir" 'CV_SMH.tex' *> $buildLog
        $exitCode = $LASTEXITCODE
        $ErrorActionPreference = $previousErrorActionPreference
        if ($exitCode -ne 0) {
            Get-Content $buildLog -Tail 50
            throw "pdflatex failed on pass $pass with exit code $exitCode. See $buildLog."
        }
    }
    $sourcePdf = Join-Path $buildDir 'CV_SMH.pdf'
    if (-not (Test-Path $sourcePdf)) { throw "Expected output was not created: $sourcePdf" }
    if ($Preview) {
        Write-Output "Built preview $sourcePdf"
        return
    }
    Copy-Item -LiteralPath $sourcePdf -Destination (Join-Path $projectRoot 'files\CV_smhong.pdf') -Force
    Write-Output 'Built files\CV_smhong.pdf'
} finally {
    Pop-Location
}


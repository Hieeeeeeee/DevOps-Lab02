[CmdletBinding()]
param(
    [string]$ProjectPath = $PSScriptRoot
)

$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $false

foreach ($name in @('code', 'git', 'node', 'docker')) {
    $tool = Get-Command $name -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($tool) {
        $result = & $name --version 2>&1
        if ($LASTEXITCODE -eq 0) {
            $version = $result | Select-Object -First 1
            Write-Host "$name $version"
        }
        else {
            Write-Warning "Tim thay $name, nhung lenh --version chua chay duoc"
        }
    }
    else {
        Write-Warning "Chua tim thay $name trong PATH"
    }
}

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw 'Can Git de khoi tao du an'
}

$root = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($ProjectPath)
foreach ($directory in @('src', 'tests', 'docs')) {
    New-Item -ItemType Directory -Path (Join-Path $root $directory) -Force | Out-Null
}
if (-not (Test-Path -LiteralPath (Join-Path $root '.git'))) {
    git -C $root init -b main
    if ($LASTEXITCODE -ne 0) { throw 'Khoi tao Git that bai' }
}

$ignorePath = Join-Path $root '.gitignore'
if (-not (Test-Path -LiteralPath $ignorePath)) {
    Set-Content -LiteralPath $ignorePath -Value @('node_modules/', '.env', '.env.*', '*.log', '.vscode/', 'dist/') -Encoding UTF8
}

Write-Host "Da san sang: $root"
Write-Host 'Thu muc: src, tests, docs'

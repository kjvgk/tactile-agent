# Installs Tactile for the current Windows user. No admin rights needed.
#
#   From the web:       irm https://raw.githubusercontent.com/kjvgk/tactile-agent/main/install.ps1 | iex
#   From this folder:   powershell -ExecutionPolicy Bypass -File install.ps1
#
# It finds Python 3.9+ (or installs it with winget), then lets tactile.py install itself:
# files in %LOCALAPPDATA%\Programs\Tactile, Start menu and desktop shortcuts, and a `tactile` command.
& {
  param([string]$Here)
  $ErrorActionPreference = 'Stop'
  $ProgressPreference = 'SilentlyContinue'
  $repo = 'kjvgk/tactile-agent'
  $branch = 'main'

  function Find-Python {
    foreach ($c in @(@('py', '-3'), @('python'), @('python3'))) {
      $exe = Get-Command $c[0] -ErrorAction SilentlyContinue | Select-Object -First 1
      if (-not $exe) { continue }
      $rest = @($c | Select-Object -Skip 1)
      try {
        $out = & $exe.Source @rest -c 'import sys; print(sys.executable if sys.version_info >= (3, 9) else str())' 2>$null
        if ($LASTEXITCODE -eq 0 -and $out) { return ([string]$out).Trim() }
      } catch { }
    }
    return $null
  }

  $local = $Here -and (Test-Path (Join-Path $Here 'tactile.py'))
  Write-Host 'Installing Tactile'
  $py = Find-Python
  if (-not $py) {
    if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
      Write-Host 'Python 3.9 or newer is needed. Install it from https://www.python.org/downloads/ and run this again.' -ForegroundColor Yellow
      return
    }
    Write-Host 'Python is missing. Installing it with winget.'
    winget install --id Python.Python.3.13 -e --scope user --accept-package-agreements --accept-source-agreements | Out-Host
    $env:Path = [Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' + [Environment]::GetEnvironmentVariable('Path', 'User')
    $py = Find-Python
    if (-not $py) { Write-Host 'Python was installed. Open a new PowerShell window and run this again.' -ForegroundColor Yellow; return }
  }

  $tmp = $null
  try {
    if ($local) {
      $src = $Here
    } else {
      [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
      $src = $tmp = Join-Path ([IO.Path]::GetTempPath()) ('tactile-' + [Guid]::NewGuid().ToString('N'))
      New-Item -ItemType Directory -Path (Join-Path $tmp 'ui') | Out-Null
      foreach ($name in 'tactile.py', 'ui/index.html') {
        Invoke-WebRequest -UseBasicParsing -Uri "https://raw.githubusercontent.com/$repo/$branch/$name" -OutFile (Join-Path $tmp $name)
      }
    }
    & $py (Join-Path $src 'tactile.py') --install --launch
    if ($LASTEXITCODE -ne 0) { throw 'The installation did not finish.' }

    # Versions before 2.0 made a "Tactile Agent" shortcut that would keep opening the old copy.
    $desktop = [Environment]::GetFolderPath('Desktop')
    if ($desktop) {
      $old = Join-Path $desktop 'Tactile Agent.lnk'
      if (Test-Path -LiteralPath $old) { Remove-Item -LiteralPath $old; Write-Host 'Removed the old "Tactile Agent" shortcut.' }
    }
  } finally {
    if ($tmp) { Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue }
  }
} $PSScriptRoot

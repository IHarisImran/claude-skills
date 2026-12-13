# Read-only PC snapshot. Only writes the file named in -Out.
param([string]$Out, [switch]$Quick)
$ErrorActionPreference = 'SilentlyContinue'

function Get-Bar([double]$Pct) {
    $n = [math]::Max(0, [math]::Min(20, [int][math]::Round($Pct / 5)))
    '[' + ([string][char]0x2588 * $n) + ([string][char]0x2591 * (20 - $n)) + "] $([math]::Round($Pct))%"
}
function Get-SizeText([string]$Path) {
    # A busy folder can fail mid-scan and return nothing, so retry and never show a blank as zero.
    foreach ($try in 1..3) {
        $files = $null
        $files = @(Get-ChildItem -LiteralPath $Path -Recurse -Force -File -ErrorVariable scanErr)
        if ($null -ne $files) { return ('{0:N2} GB{1}' -f (($files | Measure-Object Length -Sum).Sum / 1GB), $(if ($scanErr) { ' or more (some files unreadable)' })) }
    }
    'size unknown'
}

$report = & {
    $os = Get-CimInstance Win32_OperatingSystem
    "Snapshot $(Get-Date -Format 'yyyy-MM-dd HH:mm'), last restart $($os.LastBootUpTime.ToString('yyyy-MM-dd HH:mm'))"
    foreach ($d in Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' | Where-Object Size) {
        "Disk $($d.DeviceID) {0} used, {1:N1} of {2:N1} GB free" -f (Get-Bar (100 * (1 - $d.FreeSpace / $d.Size))), ($d.FreeSpace / 1GB), ($d.Size / 1GB)
    }
    $used = $os.TotalVisibleMemorySize - $os.FreePhysicalMemory
    "RAM     {0} used, {1:N1} of {2:N1} GB" -f (Get-Bar (100 * $used / $os.TotalVisibleMemorySize)), ($used / 1MB), ($os.TotalVisibleMemorySize / 1MB)

    '', '== Apps using most RAM'
    Get-Process | Group-Object ProcessName | ForEach-Object {
        [pscustomobject]@{ Name = $_.Name; MB = [math]::Round(($_.Group | Measure-Object WorkingSet64 -Sum).Sum / 1MB) }
    } | Sort-Object MB -Descending | Select-Object -First 10 | ForEach-Object { "$($_.Name): $($_.MB) MB" }

    '', '== Starts with Windows'
    $cv = 'Software\Microsoft\Windows\CurrentVersion'
    foreach ($e in @('HKCU:', "$cv\Run", 'Run'), @('HKLM:', "$cv\Run", 'Run'), @('HKLM:', "Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Run", 'Run32')) {
        $run = Get-Item "$($e[0])\$($e[1])"
        $approved = Get-Item "$($e[0])\$cv\Explorer\StartupApproved\$($e[2])"
        foreach ($n in $run.GetValueNames()) {
            $flag = if ($approved) { $approved.GetValue($n) }
            "${n}: $(if ($flag -and $flag[0] % 2) { 'off' } else { 'on' })"
        }
    }
    foreach ($f in [Environment]::GetFolderPath('Startup'), [Environment]::GetFolderPath('CommonStartup')) {
        Get-ChildItem -LiteralPath $f -File | Where-Object Name -ne 'desktop.ini' | ForEach-Object { "$($_.Name): in Startup folder" }
    }
    $store = 'HKCU:\Software\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\AppModel\SystemAppData'
    foreach ($app in Get-ChildItem $store) {
        foreach ($t in Get-ChildItem $app.PSPath) {
            $state = $t.GetValue('State')
            if ($null -ne $state -and $null -ne $t.GetValue('UserEnabledStartupOnce')) { "$($app.PSChildName -replace '_[^_]+$') / $($t.PSChildName) (Store): $(if ($state -eq 2) { 'on' } else { "off, state $state" })" }
        }
    }

    if (-not $Quick) {
        '', '== Caches and other usual suspects'
        $paths = @(
            $env:TEMP, "$env:LOCALAPPDATA\npm-cache", "$env:LOCALAPPDATA\Yarn\Cache", "$env:LOCALAPPDATA\pip\Cache",
            "$env:USERPROFILE\.cache\puppeteer", "$env:USERPROFILE\.gradle\caches", "$env:LOCALAPPDATA\CrashDumps",
            "$env:LOCALAPPDATA\Docker\wsl", "$env:SystemRoot\SoftwareDistribution\Download"
        )
        foreach ($b in 'Google\Chrome', 'Microsoft\Edge') {
            foreach ($p in Get-ChildItem "$env:LOCALAPPDATA\$b\User Data" -Directory | Where-Object Name -match '^(Default|Profile \d+)$') {
                $paths += "$($p.FullName)\Cache", "$($p.FullName)\Code Cache"
            }
        }
        foreach ($p in $paths | Where-Object { Test-Path -LiteralPath $_ }) { "$(Get-SizeText $p)  $p" }
    }

    '', '== Recycle Bin'
    $items = @((New-Object -ComObject Shell.Application).Namespace(10).Items())
    "{0} items, {1:N2} GB" -f $items.Count, (($items | ForEach-Object { $_.ExtendedProperty('Size') } | Measure-Object -Sum).Sum / 1GB)
}
$report
if ($Out) { $report | Out-File -LiteralPath $Out -Encoding utf8 -ErrorAction Stop }

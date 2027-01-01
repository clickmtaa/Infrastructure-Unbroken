#Requires -RunAsAdministrator
# Get-DiskHealth.ps1 - checks disk health and temperature, and logs every result

param(
    [string]$LogDir   = "C:\Logs\DiskHealth",
    [int]$MaxTempC    = 45,
    [int]$KeepDays    = 90,
    [string]$SmtpServer,
    [string]$From,
    [string]$To
)

$ErrorActionPreference = "Stop"
New-Item -ItemType Directory -Path $LogDir -Force | Out-Null
$LogFile = Join-Path $LogDir ("DiskHealth_{0:yyyy-MM-dd}.log" -f (Get-Date))

function Write-Log {
    param(
        [string]$Message,
        [ValidateSet("INFO","WARN","ERROR")][string]$Level = "INFO"
    )
    $Line = "{0:yyyy-MM-dd HH:mm:ss} [{1}] {2}" -f (Get-Date), $Level, $Message
    Add-Content -Path $LogFile -Value $Line
    Write-Host $Line
}

try {
    Write-Log "Disk health check started on $env:COMPUTERNAME"
    $Alerts = @()
    $Disks  = @(Get-PhysicalDisk)
    if ($Disks.Count -eq 0) { throw "No physical disks found." }

    foreach ($Disk in $Disks) {
        $Name = "$($Disk.FriendlyName) (S/N $($Disk.SerialNumber))"
        $Temp = $null
        try {
            $Temp = ($Disk | Get-StorageReliabilityCounter).Temperature
        }
        catch {
            Write-Log "$Name - could not read temperature: $($_.Exception.Message)" WARN
        }

        $Problems = @()
        if ($Disk.HealthStatus -ne "Healthy") { $Problems += "health is $($Disk.HealthStatus)" }
        if ($Temp -gt $MaxTempC)              { $Problems += "temperature is $Temp C" }

        $TempText = if ($Temp) { "$Temp C" } else { "not reported" }
        Write-Log "$Name - Health: $($Disk.HealthStatus), Temp: $TempText"

        if ($Problems) {
            $Alert = "$Name - $($Problems -join '; ')"
            Write-Log $Alert WARN
            $Alerts += $Alert
        }
    }

    if ($Alerts -and $SmtpServer -and $From -and $To) {
        Send-MailMessage -SmtpServer $SmtpServer -From $From -To $To `
            -Subject "Disk alert on $env:COMPUTERNAME" `
            -Body ($Alerts -join "`r`n")
        Write-Log "Alert email sent to $To"
    }
    elseif ($Alerts) {
        Write-Log "Email settings not supplied, so no alert email was sent" WARN
    }

    # Delete only this script's own old logs
    Get-ChildItem -Path $LogDir -Filter "DiskHealth_*.log" -File |
        Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-$KeepDays) } |
        Remove-Item

    Write-Log "Check finished: $($Disks.Count) disk(s), $($Alerts.Count) alert(s)"
    if ($Alerts) { exit 1 } else { exit 0 }
}
catch {
    Write-Log "Check failed: $($_.Exception.Message)" ERROR
    exit 2
}

$GetDate = Get-Date;
$hostname = hostname;

Write-Output $GetDate;
Write-Output "Hostname: $hostname`n"

Write-Output "============================`n"

Write-Output "Uptime: "
# Source: https://www.tutorialspoint.com/article/how-to-get-the-system-uptime-with-powershell
Get-CimInstance -ClassName Win32_OperatingSystem | Select LastBootUpTime

# This only works in Powershell 7
# Get-Uptime;

Write-Output "============================`n"

Write-Output "Domain Controller Status: "
# Assistance from Claude
Get-ADDomainController -Filter * | Select-Object Hostname, IPv4Address, OperatingSystem;

Write-Output "DNS service status: "
Get-Service -Name DNS;

Write-Output "============================`n"

Write-Output "Available Disk Space: "
Get-PSDrive -Name C;

Write-Host Available Memory: `n;
# Source: https://www.powershelltips.com/powershell-monitor-cpu-memory/
$os = Get-CimInstance Win32_OperatingSystem

$totalGB   = [math]::Round($os.TotalVisibleMemorySize / 1MB, 2)
$freeGB    = [math]::Round($os.FreePhysicalMemory / 1MB, 2)
$usedGB    = $totalGB - $freeGB
$usedPct   = [math]::Round(($usedGB / $totalGB) * 100, 1)
$freeMem = [math]::Round(100 - $usedPct, 1)

Write-Output "Total RAM:  $totalGB GB"
Write-Output "Used:       $usedGB GB ($usedPct%)"
Write-Output "Free:       $freeGB GB ($freeMem%)"

Write-Output "============================`n"

Write-Output "Event log errors: "
Get-EventLog -LogName System -EntryType Error | Format-Table;

Write-Output "============================`n"

Write-Output "Recently created users: "
# Source: https://techexpert.tips/powershell/powershell-finding-user-accounts-recently-created/
$Days = 10
$Time = (Get-Date).Adddays(-($Days))
Get-ADUser -Filter * -Property whenCreated | Where {$_.whenCreated -gt $Time} | ft Name, WhenCreated

Write-Output "Locked-out accounts: `n"
Search-ADAccount -LockedOut;

Write-Output "Recently disabled accounts: "
Search-ADAccount -AccountDisabled | Select-Object Name, Enabled;
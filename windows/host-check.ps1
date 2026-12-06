
Write-Host "=================================="
Write-Host " AAHIL CLOUD PC - WINDOWS CHECK"
Write-Host "=================================="

Write-Host "`n[1] Operating System"
Get-CimInstance Win32_OperatingSystem |
Select-Object Caption, Version, OSArchitecture

Write-Host "`n[2] CPU Information"
Get-CimInstance Win32_Processor |
Select-Object Name, NumberOfCores, NumberOfLogicalProcessors

Write-Host "`n[3] RAM Information"
$ram = Get-CimInstance Win32_ComputerSystem
"Total RAM: {0:N2} GB" -f ($ram.TotalPhysicalMemory / 1GB)

Write-Host "`n[4] Storage Information"
Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
Select-Object DeviceID,
@{Name="TotalGB";Expression={[math]::Round($_.Size/1GB,2)}},
@{Name="FreeGB";Expression={[math]::Round($_.FreeSpace/1GB,2)}}

Write-Host "`n[5] Graphics Information"
Get-CimInstance Win32_VideoController |
Select-Object Name, DriverVersion, AdapterRAM

Write-Host "`n=================================="
Write-Host " WINDOWS HOST CHECK COMPLETE"
Write-Host "=================================="
Write-Host "`n[6] CPU and Disk Details"

Get-CimInstance Win32_Processor |
Select-Object Name, NumberOfCores, NumberOfLogicalProcessors

Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
Select-Object DeviceID,
@{Name="TotalGB";Expression={[math]::Round($_.Size/1GB,2)}},
@{Name="FreeGB";Expression={[math]::Round($_.FreeSpace/1GB,2)}}

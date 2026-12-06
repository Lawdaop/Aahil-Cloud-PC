
Write-Host "=== AAHIL CLOUD PC ==="

$os = Get-CimInstance Win32_OperatingSystem
Write-Host "`nOS: $($os.Caption)"

$cpu = Get-CimInstance Win32_Processor
Write-Host "`nCPU:"
$cpu | ForEach-Object {
    Write-Host "Name: $($_.Name)"
    Write-Host "Cores: $($_.NumberOfCores)"
    Write-Host "Threads: $($_.NumberOfLogicalProcessors)"
}

$ram = Get-CimInstance Win32_ComputerSystem
Write-Host "`nRAM: $([math]::Round($ram.TotalPhysicalMemory / 1GB, 2)) GB"

Write-Host "`nSTORAGE:"
Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
ForEach-Object {
    Write-Host "Drive: $($_.DeviceID)"
    Write-Host "Total: $([math]::Round($_.Size / 1GB, 2)) GB"
    Write-Host "Free: $([math]::Round($_.FreeSpace / 1GB, 2)) GB"
}

Write-Host "`nGRAPHICS:"
Get-CimInstance Win32_VideoController |
ForEach-Object {
    Write-Host "GPU: $($_.Name)"
    Write-Host "Driver: $($_.DriverVersion)"
}

Write-Host "`n=== CHECK COMPLETE ==="

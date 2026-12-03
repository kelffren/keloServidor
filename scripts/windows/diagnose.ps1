$ErrorActionPreference = 'Stop'
Get-CimInstance Win32_ComputerSystem | Select-Object Manufacturer,Model
Get-CimInstance Win32_BIOS | Select-Object SMBIOSBIOSVersion
powercfg /a
powercfg /devicequery wake_armed
powercfg /devicequery wake_programmable
Get-NetAdapter | Select-Object Name,InterfaceDescription,Status

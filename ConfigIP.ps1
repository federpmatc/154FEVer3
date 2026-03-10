<#
.SYNOPSIS
    Configures network settings and renames the computer.
#>
[CmdletBinding()]
param (
    [Parameter(Mandatory=$true)]
    [string]$IPAddress,

    [Parameter(Mandatory=$true)]
    [byte]$SubnetMask,

    [Parameter(Mandatory=$true)]
    [string]$DNSServer,

    [Parameter(Mandatory=$true)]
    [string]$ComputerName
)

# dentify the active physical network adapter
$ifIndex = Get-NetAdapter -Physical | where-object Status -eq Up | Select-Object -ExpandProperty ifIndex

# Apply IP Address
Write-Host "Configuring IP Address $IPAddress..." -ForegroundColor Cyan
New-NetIPAddress -IPAddress $IPAddress -PrefixLength $SubnetMask -InterfaceIndex $ifIndex

# Apply DNS Settings
Write-Host "Setting DNS to $DNSServer..." -ForegroundColor Cyan
Set-DnsClientServerAddress -InterfaceIndex $ifIndex -ServerAddresses $DNSServer

# Rename Computer
Write-Host "Renaming computer to $ComputerName..." -ForegroundColor Cyan
Rename-Computer -NewName $ComputerName -Force -ErrorAction SilentlyContinue

Write-Host "Configuration complete" -ForegroundColor Green

$response = Read-host "Enter yes to Reboot"
if ($response.ToLower() -eq "yes") {
    Restart-Computer
} 

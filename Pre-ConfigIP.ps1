$ifIndex = Get-NetAdapter -Physical | where-object Status -eq Up | Select-Object -ExpandProperty ifIndex

New-netIPAddress -IPAddress 172.16.22.51 -PrefixLength 24 -InterfaceIndex $ifIndex

Set-DnsClientServerAddress -InterfaceIndex $ifIndex -ServerAddresses 172.16.22.51

#rename computer
Rename-Computer -NewName DC1
Restart-Computer 

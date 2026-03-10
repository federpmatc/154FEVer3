#Remove IP address
$interface = Get-NetAdapter -Physical | where-object Status -eq Up |Get-NetIPInterface -AddressFamily "IPv4"
If ($interface.Dhcp -eq "Disabled") {
 # Remove existing gateway
If (($interface | Get-NetIPConfiguration).Ipv4DefaultGateway) {$interface | Remove-NetRoute -Confirm:$false}
 # Enable DHCP
 $interface | Set-NetIPInterface -DHCP Enabled
 # Configure the DNS Servers automatically
 $interface | Set-DnsClientServerAddress -ResetServerAddresses
}
Write-Host "Done!"
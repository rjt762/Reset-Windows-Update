Write-Output "Stopping Windows Update Services..."
Stop-Service -Name "wuauserv"
Stop-Service -Name "bits"
Stop-Service -Name "cryptsvc"
Stop-Service -Name "msiserver"
Write-Output "Windows Update Services stopped!"
Write-Output ""

Write-Output "Clearing Windows Update Cache Folders..."
Move-Item -Path "C:\Windows\SoftwareDistribution" -Destination "C:\Windows\SoftwareDistribution.old" -Force
Move-Item -Path "C:\Windows\System32\catroot2" -Destination "C:\Windows\System32\catroot2.old" -Force
Write-Output "Windows Update Cache Folders cleared!"
Write-Output ""

Write-Output "Restarting Windows Update Services..."
Start-Service -Name "wuauserv"
Start-Service -Name "bits"
Start-Service -Name "cryptsvc"
Start-Service -Name "msiserver"
Write-Output "Windows Update Services restarted! Please reboot then check for updates again."
Pause

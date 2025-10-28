# PowerShell script to get current user information
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$userPrincipal = New-Object System.Security.Principal.WindowsPrincipal($currentUser)

Write-Host "Current User Information:"
Write-Host "Username: $($currentUser.Name)"
Write-Host "User Type: $($currentUser.User)"
Write-Host "Is Administrator: $($userPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator))"

# Alternative method using environment variables
Write-Host ""
Write-Host "Alternative method using environment variables:"
Write-Host "Username: $env:USERNAME"
Write-Host "User Domain: $env:USERDOMAIN"
Write-Host "Computer Name: $env:COMPUTERNAME"
Write-Host "Home Directory: $env:USERPROFILE"

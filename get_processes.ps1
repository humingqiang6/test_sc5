# PowerShell script to get list of processes and save to a file with random name
$processes = Get-Process
$randomName = [System.IO.Path]::GetRandomFileName()
$fileName = "$randomName.txt"
$processes | Out-File -FilePath $fileName
Write-Host "Processes saved to $fileName"
# PowerShell script to get list of processes and save to a file with random name

# Generate a random filename
$randomName = "processes_" + (Get-Random -Maximum 999999) + ".txt"

# Get the list of processes and save to the file with the random name
Get-Process | Out-File -FilePath $randomName

Write-Host "Process list saved to: $randomName"
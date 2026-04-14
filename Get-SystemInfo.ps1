function Get-SystemInfo {
    <#
    .SYNOPSIS
        Coleta informações do sistema e salva em um arquivo com nome aleatório.
    
    .DESCRIPTION
        Esta função obtém informações detalhadas do sistema operacional, hardware,
        rede e discos, e salva os dados em um arquivo de texto com nome aleatório.
    
    .PARAMETER OutputDir
        Diretório onde o arquivo será salvo. Padrão: diretório temporário.
    
    .EXAMPLE
        Get-SystemInfo
        Salva as informações no diretório temporário com nome aleatório.
    
    .EXAMPLE
        Get-SystemInfo -OutputDir "C:\Logs"
        Salva as informações no diretório C:\Logs com nome aleatório.
    #>
    
    [CmdletBinding()]
    param(
        [string]$OutputDir = $env:TEMP
    )
    
    # Garante que o diretório existe
    if (-not (Test-Path -Path $OutputDir)) {
        New-Item -Path $OutputDir -ItemType Directory -Force | Out-Null
    }
    
    # Gera nome aleatório para o arquivo
    $randomName = -join ((65..90) + (97..122) + (48..57) | Get-Random -Count 12 | ForEach-Object {[char]$_})
    $fileName = "SystemInfo_$randomName.txt"
    $filePath = Join-Path -Path $OutputDir -ChildPath $fileName
    
    Write-Host "Coletando informações do sistema..." -ForegroundColor Cyan
    
    # Coleta as informações do sistema
    $systemInfo = @"
================================================================================
                        RELATÓRIO DE INFORMAÇÕES DO SISTEMA
                        Gerado em: $(Get-Date -Format 'dd/MM/yyyy HH:mm:ss')
================================================================================

--------------------------------------------------------------------------------
1. INFORMAÇÕES DO SISTEMA OPERACIONAL
--------------------------------------------------------------------------------
$(Get-WmiObject -Class Win32_OperatingSystem | Select-Object Caption, Version, BuildNumber, OSArchitecture, LastBootUpTime | Format-List | Out-String)

--------------------------------------------------------------------------------
2. INFORMAÇÕES DO PROCESSADOR
--------------------------------------------------------------------------------
$(Get-WmiObject -Class Win32_Processor | Select-Object Name, NumberOfCores, NumberOfLogicalProcessors, MaxClockSpeed | Format-List | Out-String)

--------------------------------------------------------------------------------
3. MEMÓRIA RAM
--------------------------------------------------------------------------------
$(Get-WmiObject -Class Win32_PhysicalMemory | Select-Object Capacity, Speed, Manufacturer | Format-Table -AutoSize | Out-String)
Memória Total Disponível: $([math]::Round((Get-WmiObject -Class Win32_OperatingSystem).TotalVisibleMemorySize / 1MB, 2)) GB

--------------------------------------------------------------------------------
4. INFORMAÇÕES DE DISCO
--------------------------------------------------------------------------------
$(Get-WmiObject -Class Win32_DiskDrive | Select-Object Model, Size, MediaType | Format-Table -AutoSize | Out-String)
$(Get-WmiObject -Class Win32_LogicalDisk -Filter "DriveType=3" | Select-Object DeviceID, VolumeName, @{Name='Size(GB)';Expression={[math]::Round($_.Size/1GB,2)}}, @{Name='FreeSpace(GB)';Expression={[math]::Round($_.FreeSpace/1GB,2)}} | Format-Table -AutoSize | Out-String)

--------------------------------------------------------------------------------
5. INFORMAÇÕES DE REDE
--------------------------------------------------------------------------------
$(Get-WmiObject -Class Win32_NetworkAdapterConfiguration | Where-Object {$_.IPEnabled -eq $true} | Select-Object Description, IPAddress, IPSubnet, DefaultIPGateway, MACAddress | Format-List | Out-String)

--------------------------------------------------------------------------------
6. INFORMAÇÕES DE VÍDEO
--------------------------------------------------------------------------------
$(Get-WmiObject -Class Win32_VideoController | Select-Object Name, VideoProcessor, DriverVersion | Format-List | Out-String)

--------------------------------------------------------------------------------
7. USUÁRIO E DOMÍNIO
--------------------------------------------------------------------------------
Usuário Atual: $env:USERNAME
Domínio: $env:USERDOMAIN
Nome do Computador: $env:COMPUTERNAME

================================================================================
                                FIM DO RELATÓRIO
================================================================================
"@
    
    # Salva as informações no arquivo
    $systemInfo | Out-File -FilePath $filePath -Encoding UTF8 -Force
    
    Write-Host "Informações salvas com sucesso em: $filePath" -ForegroundColor Green
    
    # Retorna o caminho do arquivo criado
    return $filePath
}

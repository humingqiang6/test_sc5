# Função PowerShell para obter informações do sistema e salvar em um arquivo com nome aleatório
function Get-SystemInfo {
    # Obtém informações do sistema
    $systemInfo = Get-ComputerInfo
    
    # Gera um nome de arquivo aleatório
    $randomFileName = "SystemInfo_" + (Get-Random -Maximum 99999) + ".txt"
    
    # Caminho completo do arquivo
    $filePath = Join-Path $PWD $randomFileName
    
    # Formata as informações do sistema
    $output = "=== Informações do Sistema ===`n"
    $output += "Data e Hora: $(Get-Date)`n`n"
    $output += "Nome do Computador: $($systemInfo.CsName)`n"
    $output += "Fabricante: $($systemInfo.CsManufacturer)`n"
    $output += "Modelo: $($systemInfo.CsModel)`n"
    $output += "Sistema Operacional: $($systemInfo.OSName)`n"
    $output += "Versão do SO: $($systemInfo.OSVersion)`n"
    $output += "Arquitetura: $($systemInfo.OSArchitecture)`n"
    $output += "Total de RAM: $($systemInfo.TotalPhysicalMemory / 1MB) MB`n"
    $output += "Processador: $($systemInfo.CsProcessors.Name)`n"
    $output += "Usuário: $($env:USERNAME)`n"
    $output += "Domínio: $($systemInfo.CsDomain)`n"
    
    # Salva as informações no arquivo
    $output | Out-File -FilePath $filePath -Encoding UTF8
    
    Write-Host "Informações do sistema salvas em: $filePath"
    
    # Retorna o caminho do arquivo
    return $filePath
}

# Chama a função
Get-SystemInfo
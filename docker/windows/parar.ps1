# Desliga o Ibase no Windows. Chamado por "Parar Ibase.bat".
# Os dados (banco, usuários, arquivos) continuam guardados para a próxima vez.

$ErrorActionPreference = 'Continue'
$dockerDir = Split-Path -Parent $PSScriptRoot
Set-Location $dockerDir

docker info *> $null
if ($LASTEXITCODE -ne 0) {
    Write-Host 'O Docker Desktop não está ligado, então o Ibase já está desligado.'
} else {
    Write-Host 'Desligando o Ibase...'
    docker compose -f docker-compose.yml -f windows/docker-compose.windows.yml down
    if ($LASTEXITCODE -eq 0) {
        Write-Host ''
        Write-Host 'Ibase desligado. Seus dados continuam salvos.' -ForegroundColor Green
        Write-Host 'Se não for usar o Docker agora, feche o Docker Desktop para liberar ainda mais memória.'
    } else {
        Write-Host 'Não consegui desligar tudo. Veja a mensagem acima.' -ForegroundColor Red
    }
}

Write-Host ''
Read-Host 'Aperte Enter para fechar esta janela' | Out-Null

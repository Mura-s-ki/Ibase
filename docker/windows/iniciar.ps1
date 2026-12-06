# Liga o Ibase no Windows. Chamado por "Iniciar Ibase.bat".
# Na primeira vez: cria o .env com senhas novas e os atalhos na área de trabalho.

$ErrorActionPreference = 'Continue'
$windowsDir = $PSScriptRoot
$dockerDir = Split-Path -Parent $windowsDir
$repoDir = Split-Path -Parent $dockerDir
$composeArgs = @('compose', '-f', 'docker-compose.yml', '-f', 'windows/docker-compose.windows.yml')
Set-Location $dockerDir

function Sair($codigo) {
    Write-Host ''
    Read-Host 'Aperte Enter para fechar esta janela' | Out-Null
    exit $codigo
}

function Erro($mensagem) {
    Write-Host ''
    Write-Host $mensagem -ForegroundColor Red
    Sair 1
}

function DockerPronto {
    docker info *> $null
    return ($LASTEXITCODE -eq 0)
}

Write-Host 'Ibase' -ForegroundColor Magenta
Write-Host ''

# 1. Docker instalado?
if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
    Start-Process 'https://www.docker.com/products/docker-desktop/'
    Erro 'O Docker Desktop não está instalado. Abri a página de download: instale, reinicie o computador e tente de novo.'
}

# 2. Docker ligado? Se não, abre o Docker Desktop e espera até 3 minutos.
if (-not (DockerPronto)) {
    # Instalação para todos os usuários fica em Arquivos de Programas; a
    # instalação por usuário (a recomendada pelo instalador) fica no AppData.
    $exe = @(
        (Join-Path $env:ProgramFiles 'Docker\Docker\Docker Desktop.exe'),
        (Join-Path $env:LOCALAPPDATA 'Programs\DockerDesktop\Docker Desktop.exe'),
        (Join-Path $env:LOCALAPPDATA 'Docker\Docker Desktop.exe')
    ) | Where-Object { Test-Path $_ } | Select-Object -First 1
    if (-not $exe) {
        $exe = Get-ChildItem -Path (Join-Path $env:LOCALAPPDATA 'Programs') -Filter 'Docker Desktop.exe' -Recurse -Depth 3 -ErrorAction SilentlyContinue |
            Select-Object -First 1 -ExpandProperty FullName
    }
    if ($exe) { Start-Process $exe }
    Write-Host 'Abrindo o Docker Desktop. Aguarde...'
    $pronto = $false
    for ($i = 0; $i -lt 90; $i++) {
        Start-Sleep -Seconds 2
        if (DockerPronto) { $pronto = $true; break }
    }
    if (-not $pronto) {
        Erro 'O Docker Desktop não respondeu. Abra o Docker Desktop, espere aparecer "Engine running" e tente de novo.'
    }
}

# 3. Primeira vez: cria o .env com senhas e chaves novas.
if (-not (Test-Path '.env')) {
    Write-Host 'Primeira vez: gerando senhas e chaves...'
    Copy-Item '.env.example' '.env'
    docker run --rm -v "${dockerDir}:/work" -w /work alpine:3 sh windows/primeira-vez.sh
    if ($LASTEXITCODE -ne 0) {
        Remove-Item '.env' -ErrorAction SilentlyContinue
        Erro 'Não consegui gerar as senhas. Confira sua internet (na primeira vez o Docker baixa uma imagem pequena) e tente de novo.'
    }
}

# 4. Primeira vez: atalhos na área de trabalho, com o ícone do Ibase.
$desktop = [Environment]::GetFolderPath('Desktop')
$icone = Join-Path $repoDir 'apps\studio\public\favicon\favicon.ico'
$shell = New-Object -ComObject WScript.Shell
foreach ($nome in @('Iniciar Ibase', 'Parar Ibase')) {
    $atalho = Join-Path $desktop "$nome.lnk"
    if (-not (Test-Path $atalho)) {
        $lnk = $shell.CreateShortcut($atalho)
        $lnk.TargetPath = Join-Path $windowsDir "$nome.bat"
        $lnk.WorkingDirectory = $windowsDir
        if (Test-Path $icone) { $lnk.IconLocation = $icone }
        $lnk.Save()
    }
}

# 5. Painel do Ibase: baixa a versão mais nova. Sem internet, usa a que já está
#    no computador. Se ainda não existir, usa o painel oficial por enquanto.
$painel = 'ghcr.io/mura-s-ki/ibase-studio:latest'
Write-Host 'Procurando atualização do painel do Ibase...'
docker pull -q $painel *> $null
if ($LASTEXITCODE -ne 0) {
    docker image inspect $painel *> $null
    if ($LASTEXITCODE -ne 0) {
        $linha = Select-String -Path 'docker-compose.yml' -Pattern '^\s*image:\s*(supabase/studio:\S+)' | Select-Object -First 1
        if ($linha) {
            $env:IBASE_STUDIO_IMAGE = $linha.Matches[0].Groups[1].Value
            Write-Host 'O painel do Ibase ainda não está disponível. Usando o painel oficial por enquanto.' -ForegroundColor Yellow
        }
    }
}

# 6. Liga os serviços.
Write-Host 'Ligando os serviços. Na primeira vez ele baixa alguns GB, pode demorar bastante.'
docker @composeArgs up -d
if ($LASTEXITCODE -ne 0) {
    Erro 'Algum serviço não subiu. Veja a mensagem acima, ou rode "Parar Ibase" e tente de novo.'
}

# 7. Espera o painel responder (até 4 minutos).
Write-Host 'Esperando o painel ficar pronto...'
$no_ar = $false
for ($i = 0; $i -lt 120; $i++) {
    try {
        Invoke-WebRequest -Uri 'http://localhost:8000' -UseBasicParsing -TimeoutSec 3 | Out-Null
        $no_ar = $true
        break
    } catch {
        # O painel pede login (resposta 401): qualquer resposta HTTP já significa que está no ar.
        if ($_.Exception.Response) { $no_ar = $true; break }
        Start-Sleep -Seconds 2
    }
}
if (-not $no_ar) {
    Erro 'O painel não respondeu a tempo. Espere mais um minuto e abra http://localhost:8000 no navegador.'
}

# 8. Mostra os dados de acesso e abre o painel.
$config = @{}
Get-Content '.env' | ForEach-Object {
    if ($_ -match '^\s*([A-Z0-9_]+)=(.*)$') { $config[$Matches[1]] = $Matches[2] }
}

Write-Host ''
Write-Host 'O Ibase está ligado.' -ForegroundColor Green
Write-Host ''
Write-Host 'Painel:  http://localhost:8000'
Write-Host "Usuário: $($config['DASHBOARD_USERNAME'])"
Write-Host "Senha:   $($config['DASHBOARD_PASSWORD'])"
Write-Host ''
Write-Host 'Para conectar seus projetos:'
Write-Host '  URL:           http://localhost:8000'
Write-Host "  Chave pública: $($config['ANON_KEY'])"
Write-Host ''
Write-Host 'Esses dados ficam guardados no arquivo docker\.env do repositório.'
Write-Host 'Quando terminar, use o atalho "Parar Ibase" para liberar a memória.'

Start-Process 'http://localhost:8000'
Sair 0

# Ibase no Windows

Este guia liga o Ibase no seu computador com dois cliques: um atalho para ligar e outro para desligar.

## O que é o Docker

O Ibase não é um programa só. São uns 10 programas trabalhando juntos: o banco de dados, o login de usuários, o armazenamento de arquivos, a API, o painel e outros. Cada um foi feito para rodar no Linux e precisa de versões exatas de várias coisas.

O Docker resolve isso. Ele roda cada programa dentro de um **contêiner**, uma caixa isolada que já vem com tudo o que o programa precisa. Você não instala nada desses programas no Windows: o Docker baixa as caixas prontas e liga todas juntas. Quando você desliga, elas param e liberam a memória.

## Do que você precisa

- Windows 10 ou 11, 64 bits
- 8 GB de RAM (com o Ibase ligado, feche o que não estiver usando)
- Uns 15 GB livres no disco
- Internet na primeira vez, para baixar as caixas (alguns GB)

## Instalação (só uma vez)

1. **Ative o WSL:** abra o PowerShell como administrador (menu Iniciar, digite PowerShell, botão direito, **Executar como administrador**), rode `wsl --install --no-distribution` e reinicie o computador. Isso liga só a base de que o Docker precisa, sem instalar o Ubuntu nem mexer no Windows. Sem isso, o instalador do Docker falha com a mensagem "Virtual Machine Platform".
2. **Instale o Docker Desktop:** https://www.docker.com/products/docker-desktop/
   - Na tela de configuração, deixe a opção recomendada: **Per-user installation**, com **WSL 2** e o atalho na área de trabalho marcados.
   - Reinicie o computador quando ele pedir.
   - Abra o Docker Desktop uma vez e aceite os termos. Não precisa criar conta: dá para pular o login.
3. **Baixe o seu repositório:** instale o GitHub Desktop (https://desktop.github.com/), entre com a sua conta e clone o `Mura-s-ki/Ibase`.
4. Abra a pasta do repositório, entre em `docker\windows` e dê dois cliques em **Iniciar Ibase.bat**.

Na primeira vez ele:

- gera senhas novas só para você;
- cria os atalhos **Iniciar Ibase** e **Parar Ibase** na sua área de trabalho;
- baixa as caixas do Docker (pode levar de 10 a 30 minutos, dependendo da internet).

No fim, a janela mostra o usuário e a senha do painel e abre o painel no navegador.

## Uso no dia a dia

- **Ligar:** atalho **Iniciar Ibase** na área de trabalho. O painel abre em http://localhost:8000.
- **Desligar:** atalho **Parar Ibase**. Seus dados continuam salvos para a próxima vez.
- **Usuário, senha e chaves:** ficam no arquivo `docker\.env` do repositório. Não envie esse arquivo para ninguém; ele já está fora do Git.

Depois de desligar, feche também o Docker Desktop se quiser liberar toda a memória.

## Conectar um projeto seu

Com o Ibase ligado, um site ou jogo que roda no seu computador usa a biblioteca `@supabase/supabase-js`:

```js
import { createClient } from '@supabase/supabase-js'

const ibase = createClient('http://localhost:8000', 'COLE_AQUI_A_CHAVE_PUBLICA')
```

A **chave pública** aparece na janela do Iniciar Ibase e no `docker\.env`, como `ANON_KEY`.

Isso funciona enquanto o projeto roda no seu computador. Um site publicado na internet não alcança o Ibase do seu notebook.

## Problemas comuns

- **"O Docker Desktop não está instalado"**: instale pelo passo 1 e reinicie o computador.
- **O Docker Desktop reclama de WSL:** abra o PowerShell como administrador, rode `wsl --update` e reinicie.
- **O Docker Desktop reclama de virtualização:** ela precisa estar ligada na BIOS do notebook (opção "Intel Virtualization Technology" ou "VT-x").
- **Porta 8000 em uso:** outro programa está usando a porta. Feche-o, ou troque `API_GW_HTTP_PORT=8000` no `docker\.env` por outra, como `8100`, e acesse `http://localhost:8100`.
- **Ficou lento:** com 8 GB de RAM, feche o navegador com muitas abas e outros programas pesados enquanto usa o Ibase.

## Observações

- O painel que o Docker baixa é a versão oficial pronta, então ele aparece com o logo da Supabase. Rodar o painel do Ibase exige compilar a sua própria versão, que é um passo separado.
- Para apagar tudo e começar do zero, incluindo os dados, desligue o Ibase e rode no PowerShell, dentro da pasta `docker`:
  `docker compose -f docker-compose.yml -f windows/docker-compose.windows.yml down -v`
  Depois apague o arquivo `docker\.env`. **Isso apaga o banco de dados de vez.**

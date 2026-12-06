<p align="center">
  <img src="../packages/common/assets/images/supabase-logo-wordmark--light.svg#gh-light-mode-only" alt="Ibase" height="56">
  <img src="../packages/common/assets/images/supabase-logo-wordmark--dark.svg#gh-dark-mode-only" alt="Ibase" height="56">
</p>

# Ibase

O Ibase é uma plataforma de desenvolvimento em Postgres: banco de dados, autenticação, APIs geradas automaticamente, assinaturas em tempo real, edge functions, armazenamento de arquivos, embeddings vetoriais e um painel para administrar tudo isso.

O Ibase é um trabalho derivado do monorepo open source do [Supabase](https://github.com/supabase/supabase), distribuído sob a Licença Apache 2.0. Veja o arquivo [NOTICE](../NOTICE) para a atribuição e um resumo do que foi alterado.

## Funcionalidades

- Banco de dados Postgres
- Autenticação e autorização
- APIs geradas automaticamente: REST, GraphQL e assinaturas em tempo real
- Funções: funções de banco de dados e edge functions
- Armazenamento de arquivos
- Kit de IA e vetores/embeddings
- Painel (Studio)

## Como funciona

O Ibase combina ferramentas open source, cada uma rodando como um serviço próprio:

- [Postgres](https://www.postgresql.org/): banco de dados objeto-relacional.
- [Realtime](https://github.com/supabase/realtime): servidor em Elixir que transmite as mudanças do banco por websockets.
- [PostgREST](https://postgrest.org/): transforma o banco em uma API RESTful.
- [Auth](https://github.com/supabase/auth): API de autenticação baseada em JWT para cadastro, login e sessões.
- [Storage](https://github.com/supabase/storage): API RESTful para arquivos no S3, com permissões no Postgres.
- [pg_graphql](https://github.com/supabase/pg_graphql): extensão do Postgres que expõe uma API GraphQL.
- [postgres-meta](https://github.com/supabase/postgres-meta): API RESTful para administrar o Postgres (tabelas, papéis, consultas).
- [Envoy](https://github.com/envoyproxy/envoy) ou [Kong](https://github.com/Kong/kong): gateway de API.

Esses serviços e as bibliotecas cliente (`@supabase/supabase-js` e os SDKs de outras linguagens) são projetos externos. O Ibase usa esses projetos como estão, por isso os nomes de pacotes, as imagens Docker e os nomes internos do banco (como `supabase_admin`) continuam os mesmos.

## Estrutura do repositório

| Pasta                | Conteúdo                                                     |
| -------------------- | ------------------------------------------------------------ |
| `apps/studio`        | Studio, o painel                                             |
| `apps/docs`          | Site de documentação                                         |
| `apps/design-system` | Demonstrações dos componentes de interface do Studio         |
| `apps/ui-library`    | Catálogo de blocos de interface reutilizáveis                |
| `apps/lite-studio`   | Versão leve do Studio                                        |
| `apps/kb`            | Base de conhecimento                                         |
| `apps/learn`         | Cursos                                                       |
| `packages/*`         | Componentes de interface, utilitários e dados compartilhados |
| `docker`             | Hospedagem própria com Docker Compose                        |
| `examples`           | Apps de exemplo                                              |
| `e2e`                | Testes de ponta a ponta (Playwright)                         |

## Primeiros passos

Requisitos: Node.js (versão em [`.nvmrc`](../.nvmrc)), pnpm (versão no campo `packageManager` do [`package.json`](../package.json)) e Docker.

```sh
pnpm install
pnpm dev:studio   # Studio em http://localhost:8082
pnpm dev:docs     # site de documentação
```

Para rodar a plataforma completa por conta própria, veja [`docker/README.md`](../docker/README.md). No Windows, os atalhos em [`docker/windows`](../docker/windows/LEIA-ME.md) ligam e desligam tudo com dois cliques. Para mais comandos de desenvolvimento, veja o [DEVELOPERS.md](../DEVELOPERS.md).

## Licença

[Licença Apache 2.0](../LICENSE). Este repositório mantém a licença e a atribuição do trabalho original; veja o [NOTICE](../NOTICE).

## Traduções

- [Inglês / English](/README.md)
- [Português Brasileiro](/i18n/README.pt-br.md)

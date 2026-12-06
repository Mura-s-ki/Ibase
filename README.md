<p align="center">
  <img src="./packages/common/assets/images/supabase-logo-wordmark--light.svg#gh-light-mode-only" alt="Ibase" height="56">
  <img src="./packages/common/assets/images/supabase-logo-wordmark--dark.svg#gh-dark-mode-only" alt="Ibase" height="56">
</p>

# Ibase

Ibase is a Postgres development platform: a database, authentication, auto-generated APIs, realtime subscriptions, edge functions, file storage, vector embeddings, and a dashboard to manage all of it.

Ibase is a derivative of the open source [Supabase](https://github.com/supabase/supabase) monorepo, distributed under the Apache License 2.0. See [NOTICE](./NOTICE) for attribution and a summary of what changed.

## Features

- Postgres database
- Authentication and authorization
- Auto-generated APIs: REST, GraphQL, and realtime subscriptions
- Functions: database functions and edge functions
- File storage
- AI and vector/embeddings toolkit
- Dashboard (Studio)

## How it works

Ibase combines open source tools, each running as its own service:

- [Postgres](https://www.postgresql.org/): object-relational database.
- [Realtime](https://github.com/supabase/realtime): Elixir server that broadcasts database changes over websockets.
- [PostgREST](https://postgrest.org/): turns the database into a RESTful API.
- [Auth](https://github.com/supabase/auth): JWT-based authentication API for sign-ups, logins, and sessions.
- [Storage](https://github.com/supabase/storage): RESTful API for files in S3, with permissions in Postgres.
- [pg_graphql](https://github.com/supabase/pg_graphql): Postgres extension that exposes a GraphQL API.
- [postgres-meta](https://github.com/supabase/postgres-meta): RESTful API for managing Postgres (tables, roles, queries).
- [Envoy](https://github.com/envoyproxy/envoy) or [Kong](https://github.com/Kong/kong): API gateway.

These services and the client libraries (`@supabase/supabase-js` and the SDKs for other languages) are separate upstream projects. Ibase uses them as they are, so their package names, Docker images, and internal database names (such as `supabase_admin`) are unchanged.

## Repository structure

| Directory            | Contents                                                   |
| -------------------- | ---------------------------------------------------------- |
| `apps/studio`        | Studio, the dashboard                                      |
| `apps/docs`          | Documentation site                                         |
| `apps/design-system` | Component demos for Studio UI patterns                     |
| `apps/ui-library`    | Registry of reusable UI blocks                             |
| `apps/lite-studio`   | Lightweight Studio                                         |
| `apps/kb`            | Knowledge base                                             |
| `apps/learn`         | Courses                                                    |
| `packages/*`         | Shared UI components, utilities, and data                  |
| `docker`             | Self-hosting with Docker Compose                           |
| `examples`           | Example apps                                               |
| `e2e`                | End-to-end tests (Playwright)                              |

## Getting started

Requirements: Node.js (version in [`.nvmrc`](./.nvmrc)), pnpm (version in the `packageManager` field of [`package.json`](./package.json)), and Docker.

```sh
pnpm install
pnpm dev:studio   # Studio at http://localhost:8082
pnpm dev:docs     # documentation site
```

To run the full stack yourself, see [`docker/README.md`](./docker/README.md). For more development commands, see [DEVELOPERS.md](./DEVELOPERS.md).

## License

[Apache License 2.0](./LICENSE). This repository keeps the license and attribution of the original work; see [NOTICE](./NOTICE).

## Translations

- [English](/README.md)
- [Portuguese (Brazilian) / Português Brasileiro](/i18n/README.pt-br.md)

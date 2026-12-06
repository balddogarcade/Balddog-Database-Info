# Balddog Database Info (Supabase)

Repositorio centralizado y **público** para el esquema SQL, migraciones, políticas RLS, RPCs, Edge Functions y scripts de mantenimiento de **bald.dog ARCADE** (consumido por [`Balddog-Android-App`](../Balddog-Android-App) y [`Balddog-Main-Webpage`](../Balddog-Main-Webpage)).

## Estructura

```text
Balddog-Database-Info/
├── supabase/
│   ├── config.toml          # Configuración de Supabase CLI
│   ├── migrations/          # Migraciones SQL numeradas (001..073+)
│   └── functions/           # Edge Functions Deno (delete-account, send-welcome-email, turn-credentials)
├── scripts/                 # Scripts de mantenimiento y catálogo (Python)
├── docs/                    # Documentación de esquema, mantenimiento y Edge Functions
└── .agents/skills/          # Skills para agentes (ej. reset-arcade-stats)
```

## Configuración de Supabase CLI

1. Verifica la CLI instalada:
   ```bash
   supabase --version
   ```
2. Enlaza el proyecto remoto (sin commitear credenciales):
   ```bash
   supabase login
   supabase link --project-ref <SUPABASE_PROJECT_ID>
   ```
3. Lista o aplica migraciones pendientes:
   ```bash
   supabase migration list
   supabase db push
   ```

## Catálogo Resumido de Migraciones

- `001`–`006`: Esquema inicial (`profiles`, `games`, `rooms`, `high_scores`, `user_game_stats`), RLS, Realtime y RPCs de leaderboards.
- `007`–`014`, `024`, `026`, `032`–`033`, `039`–`046`, `057`–`061`, `065`–`071`, `073`: Configuración `score_config` (`rcheevos`) y catálogo curado de juegos arcade.
- `015`–`023`, `047`, `049`–`052`: Storage (`replays`, `covers`), replays `.bsv.gz`/`.bsv.zst`, perfiles públicos, red de seguidores y endurecimiento de seguridad.
- `027`–`031`, `036`–`038`, `048`, `053`–`056`, `072`: Auth Google/email, `pg_cron` (`cleanup_stale_rooms`), matchmaking, relay endpoints y RPCs web públicas.
- `062`–`064`: Esquema y RPCs de membresía **Supporter (`👑`)** con Flow Chile.

## Seguridad (Repositorio Público)

- **Nunca** agregues `.env*`, `local.properties`, `supabase/.temp/`, tokens (`sbp_*`), `SUPABASE_SERVICE_ROLE_KEY` ni contraseñas de base de datos.
- Los scripts en `scripts/` leen credenciales desde `local.properties` (ignorado por git, o fallback a `../Balddog-Android-App/local.properties`) o variables de entorno.

## Scripts de Mantenimiento (`scripts/`)

Los scripts en `scripts/` leen credenciales desde `local.properties` (ignorado por git, o fallback a `../Balddog-Android-App/local.properties`) o variables de entorno:

- [`scripts/reset-arcade-stats.py`](scripts/reset-arcade-stats.py): Reinicia a cero estadísticas, récords, historial y bucket `replays` preservando catálogo y usuarios.
- [`scripts/seed-growth-metrics.py`](scripts/seed-growth-metrics.py): Crea usuarios y partidas distribuidas por fecha e incrementa estadísticas de juegos (`--dry-run`, `--yes`, flags configurables).
- [`scripts/enrich-games-metadata.py`](scripts/enrich-games-metadata.py), [`scripts/upload-covers-supabase.py`](scripts/upload-covers-supabase.py), [`scripts/upload-covers-ipfs.py`](scripts/upload-covers-ipfs.py): Utilidades de catálogo y portadas.

Consulta [docs/DATABASE_MAINTENANCE.md](docs/DATABASE_MAINTENANCE.md) para ver instrucciones y ejemplos detallados.

## Documentación Adicional

- [docs/SCHEMA_AND_RPC_OVERVIEW.md](docs/SCHEMA_AND_RPC_OVERVIEW.md)
- [docs/EDGE_FUNCTIONS.md](docs/EDGE_FUNCTIONS.md)
- [docs/DATABASE_MAINTENANCE.md](docs/DATABASE_MAINTENANCE.md)
- [CHANGELOG.md](CHANGELOG.md)

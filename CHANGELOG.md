# Changelog

Todos los cambios notables de **Balddog-Database-Info** se documentan en este archivo.

## [2026-12-08]

### Fixed
- Migración [`supabase/migrations/079_fix_pang_score_config.sql`](supabase/migrations/079_fix_pang_score_config.sql) para corregir `VAL` en `score_config` de `pang` (eliminando `A:b0xH023C*10000000_` que sumaba `10000000` al puntaje cuando `0x023C=1`).

## [2026-12-06]

### Added
- Migración [`supabase/migrations/077_fix_next_batch_score_configs.sql`](supabase/migrations/077_fix_next_batch_score_configs.sql) para corregir las expresiones `rcheevos` (`STA`/`SUB`/`VAL`) de `darkseal`, `nrallyx`, `prehisle` y `slammast`.
- Migración [`supabase/migrations/076_clean_next_batch_titles.sql`](supabase/migrations/076_clean_next_batch_titles.sql) para limpiar los títulos públicos de `next_batch` (eliminando sufijos como `(World)` o `(VER ...)` y conservando `adb_title`).
- Migración [`supabase/migrations/075_add_next_batch_games.sql`](supabase/migrations/075_add_next_batch_games.sql) para publicar los 6 nuevos juegos (`aburner2`, `darkseal`, `nrallyx`, `prehisle`, `slammast`, `wof`) con portadas `.webp` en Supabase Storage, ROMs e imágenes en IPFS (Pinata) y `score_config` 1CC verificado.
- Script [`scripts/seed-growth-metrics.py`](scripts/seed-growth-metrics.py) para crear usuarios verificados vía Supabase Auth Admin API, generar partidas diarias en `public.match_history` sincronizadas con `public.profiles` y `public.user_game_stats`, e incrementar estadísticas globales en `public.games` con soporte `--dry-run` y flags CLI parametrizables.
- Documentación de uso y parámetros de `seed-growth-metrics.py` en [`docs/DATABASE_MAINTENANCE.md`](docs/DATABASE_MAINTENANCE.md).

### Changed
- Actualizado [`README.md`](README.md) con el listado de scripts de mantenimiento y enlace a `CHANGELOG.md`.

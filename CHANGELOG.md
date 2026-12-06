# Changelog

Todos los cambios notables de **Balddog-Database-Info** se documentan en este archivo.

## [2026-12-06]

### Added
- Script [`scripts/seed-growth-metrics.py`](scripts/seed-growth-metrics.py) para crear usuarios verificados vía Supabase Auth Admin API, generar partidas diarias en `public.match_history` sincronizadas con `public.profiles` y `public.user_game_stats`, e incrementar estadísticas globales en `public.games` con soporte `--dry-run` y flags CLI parametrizables.
- Documentación de uso y parámetros de `seed-growth-metrics.py` en [`docs/DATABASE_MAINTENANCE.md`](docs/DATABASE_MAINTENANCE.md).

### Changed
- Actualizado [`README.md`](README.md) con el listado de scripts de mantenimiento y enlace a `CHANGELOG.md`.

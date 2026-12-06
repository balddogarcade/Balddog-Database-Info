# Mantenimiento de Base de Datos: Reinicio de Estadísticas y Replays

Este documento describe cómo reiniciar a cero todas las estadísticas de actividad de juegos y jugadores en Supabase sin afectar el catálogo de juegos ni las cuentas de usuario registradas.

## Qué se elimina y reinicia

1. **Supabase Storage (`replays`):**
   - Se vacía el bucket `replays` (`POST /storage/v1/bucket/replays/empty`).
2. **Tablas truncadas (`RESTART IDENTITY CASCADE`):**
   - `public.high_scores` (récords / leaderboards 1CC)
   - `public.match_history` (historial de partidas)
   - `public.user_game_stats` (estadísticas por jugador y juego)
   - `public.matchmaking_queue` (cola de emparejamiento)
   - `public.rooms`, `public.room_messages`, `public.room_session_snapshots` (salas y sesiones activas)
3. **Contadores reiniciados a `0`:**
   - `public.games`: `download_count = 0`, `total_play_seconds = 0`
   - `public.profiles`: `total_play_seconds = 0`, `total_plays = 0`

## Qué se preserva

- Catálogo de juegos en `public.games` (metadatos, covers, `score_config`).
- BIOS en `public.game_bios`.
- Cuentas de usuario en `auth.users` y `public.profiles`.
- Relaciones sociales (`public.friendships`, `public.user_follows`).

## Uso del script automático

El script [reset-arcade-stats.py](../scripts/reset-arcade-stats.py) lee las credenciales desde `local.properties` (o variables de entorno) y ejecuta todo el proceso con verificación automática.

```bash
# Ver conteos actuales sin hacer cambios
python3 scripts/reset-arcade-stats.py --dry-run

# Ejecutar reinicio con confirmación interactiva
python3 scripts/reset-arcade-stats.py

# Ejecutar reinicio de forma no interactiva (CI / agentes)
python3 scripts/reset-arcade-stats.py --yes
```

---

## Siembra y crecimiento de métricas de actividad (`seed-growth-metrics.py`)

El script [seed-growth-metrics.py](../scripts/seed-growth-metrics.py) permite poblar de forma orgánica e incremental usuarios, partidas diarias y estadísticas de juegos dentro de un rango de fechas sin almacenar credenciales en el repositorio (lee `local.properties` o variables de entorno).

### Qué modifica

1. **Usuarios (`auth.users` y `public.profiles`):**
   - Crea `N` cuentas verificadas vía Supabase Auth Admin API (`POST /auth/v1/admin/users`), disparando `public.handle_new_user()`.
   - Distribuye su `created_at` entre `--start-date` y `--end-date`, asignando `--country-code` (por defecto `CL`).
2. **Partidas diarias (`public.match_history`):**
   - Inserta `round(total_actual * --match-growth-pct / 100)` partidas repartidas orgánicamente entre `--start-date` y `--end-date` (mezclando usuarios nuevos y existentes).
   - Sincroniza `public.profiles` (`total_plays`, `total_play_seconds`) y `public.user_game_stats` (`play_seconds`, `play_count`, `last_played_at`).
3. **Estadísticas de juegos (`public.games`):**
   - Multiplica `download_count` y `total_play_seconds` por `1 + (--game-stats-growth-pct / 100)`.

### Parámetros y ejemplos de uso

| Flag | Default | Descripción |
| --- | --- | --- |
| `--start-date` | `2026-12-03` | Fecha inicial (`YYYY-MM-DD`). |
| `--end-date` | `2026-12-06` | Fecha final (`YYYY-MM-DD`). |
| `--match-growth-pct` | `30.0` | Porcentaje de aumento sobre `match_history`. |
| `--new-users` | `18` | Cantidad de usuarios nuevos a crear. |
| `--game-stats-growth-pct` | `40.0` | Porcentaje de aumento en `public.games`. |
| `--country-code` | `CL` | Código ISO-2 asignado a los nuevos perfiles. |
| `--seed` | `20261206` | Semilla aleatoria para reproducibilidad. |
| `--dry-run` | `false` | Muestra conteos actuales y proyección sin escribir. |
| `--yes` / `-y` | `false` | Omite la confirmación interactiva. |

```bash
# Previsualizar proyección sin modificar Supabase
python3 scripts/seed-growth-metrics.py --dry-run

# Ejecutar con los valores por defecto (+30% partidas, +18 usuarios, +40% stats de juegos)
python3 scripts/seed-growth-metrics.py --yes

# Ejecutar con parámetros personalizados
python3 scripts/seed-growth-metrics.py \
  --start-date 2026-12-01 \
  --end-date 2026-12-06 \
  --match-growth-pct 25 \
  --new-users 10 \
  --game-stats-growth-pct 20 \
  --yes
```

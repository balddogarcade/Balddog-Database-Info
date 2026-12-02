# Esquema y RPCs de Base de Datos (Supabase)

Este documento resume la arquitectura SQL de **bald.dog ARCADE** definida en `supabase/migrations/`.

## Tablas Principales

- **`public.profiles`**: Perfiles de usuario, avatar (`avatar_seed`), estadísticas globales (`total_play_seconds`, `total_plays`), estado de bienvenida (`welcome_email_sent`) y membresía **Supporter** (`is_supporter`, `supporter_since`, `supporter_period_start`, `supporter_expires_at`).
- **`public.games` & `public.game_bios`**: Catálogo de juegos arcade, hashes (`sha256`, `crc32`), CIDs de IPFS, portadas (`cover_url`), metadatos de Arcade Database, y configuración de leaderboards `rcheevos` (`score_config`, `max_valid_score`).
- **`public.high_scores`**: Récords 1CC por `(game_id, user_id)`, ruta de replay en Storage (`replay_path`), `replay_sha256` único y estado de verificación headless.
- **`public.match_history` & `public.user_game_stats`**: Historial de partidas y estadísticas acumuladas por jugador y juego.
- **`public.rooms`, `public.room_messages`, `public.room_session_snapshots`, `public.matchmaking_queue`**: Salas netplay, chat en tiempo real, estado de sesión y cola de emparejamiento.
- **`public.user_follows` & `public.friendships`**: Red social de seguidores (Realtime en `055_realtime_user_follows.sql`) y amistades.
- **`public.flow_customers`, `public.flow_subscriptions`, `public.flow_invoices_transactions`, `public.flow_webhook_events`**: Suscripciones y cobros prepagos de **Supporter (`👑`)** con Flow Chile (`062`–`064`).

## Seguridad y Mantenimiento

- **RLS + `SECURITY DEFINER`**: Todas las tablas de usuario y rankings aplican Row-Level Security estricto; las operaciones públicas o atómicas se exponen vía RPCs (`submit_high_score`, `get_game_leaderboard`, `get_public_arcade_stats`, `get_platform_statistics`, `get_supporter_usernames`, `get_follow_list`, `increment_game_download`, `record_play_session`).
- **Estadísticas de plataforma (`074_get_platform_statistics_rpc.sql`)**: `public.get_platform_statistics(p_days integer DEFAULT 30)` retorna en un único JSON agregado la distribución de jugadores no anónimos por país (`countries`), sus puntajes globales (`player_points`) y la serie diaria de partidas (`daily_matches`) desde `public.match_history` (incluyendo salas privadas en el conteo agregado).
- **Storage (`replays` y `covers`)**: Soporte para replays `.bsv.gz` y `.bsv.zst` (`049`–`051`) y portadas WebP (`046`).
- **Limpieza automática (`pg_cron`)**: `public.cleanup_stale_rooms()` se ejecuta cada 5 minutos (`*/5 * * * *`, `036_enable_pg_cron_maintenance.sql`) para cerrar salas huérfanas inactivas por más de 30 minutos.

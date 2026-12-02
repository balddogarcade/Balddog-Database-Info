# AGENTS.md — Balddog-Database-Info

Este repositorio es la **única fuente de verdad** para la base de datos Supabase de **bald.dog ARCADE** (esquema, migraciones SQL, políticas RLS, RPCs, Edge Functions y scripts de mantenimiento).

## Regla Crítica de Seguridad (Repositorio Público)

- Este repositorio es **público**. **NUNCA** commitees credenciales, tokens (`sbp_*`), `SUPABASE_SERVICE_ROLE_KEY`, `SUPABASE_DB_PASSWORD`, JWTs, `.env*`, `local.properties` ni `supabase/.temp/`.
- Revisa siempre `git diff --cached` antes de hacer commit.
- Para operaciones administrativas locales, lee credenciales desde `../Balddog-Android-App/local.properties` (o variables de entorno).

## Protocolo Obligatorio: Migraciones de Base de Datos (Supabase)

1. Crea migraciones numeradas secuencialmente en `supabase/migrations/` con formato `NNN_nombre_descriptivo.sql`.
2. Mantén idempotencia y principios de mínimo privilegio:
   - Tablas nuevas deben habilitar `ALTER TABLE ... ENABLE ROW LEVEL SECURITY;` y definir políticas explícitas.
   - RPCs `SECURITY DEFINER` deben fijar `SET search_path = public, pg_temp;` y revocar/otorgar permisos explícitamente (`REVOKE ALL ... FROM public; GRANT EXECUTE ...`).
3. Ejecuta las migraciones contra Supabase mediante `supabase db push` (o Management API si corresponde) y verifica el resultado en remoto antes de dar la tarea por terminada.
4. Si modificas `score_config` de un juego, coordina la prueba unitaria correspondiente en `../Balddog-Android-App/rust/balddog-core/src/retro/leaderboard.rs`.

## Invariantes de Edge Functions (`supabase/functions/`)

- **`delete-account`**: Debe autenticar el JWT del usuario, limpiar archivos en `storage.from('replays')` y eliminar al usuario vía `auth.admin.deleteUser`.
- **`send-welcome-email`**: Debe validar JWT y preservar la idempotencia mediante `public.profiles.welcome_email_sent`.
- **`turn-credentials`**: Debe validar JWT antes de emitir credenciales TURN efímeras de Cloudflare.
- Toda modificación a una Edge Function requiere redesplegarla con `supabase functions deploy <nombre>`.

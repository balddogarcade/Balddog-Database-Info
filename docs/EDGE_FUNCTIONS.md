# Supabase Edge Functions

Todas las Edge Functions viven en `supabase/functions/` y se ejecutan en Deno sobre Supabase.

## Funciones Activas

1. **`delete-account`** (`supabase/functions/delete-account/index.ts`)
   - Autentica el JWT del usuario solicitante.
   - Limpia sus archivos en el bucket `replays` (`storage.from('replays')`).
   - Elimina la cuenta del usuario mediante `auth.admin.deleteUser`.

2. **`send-welcome-email`** (`supabase/functions/send-welcome-email/index.ts`)
   - Valida el JWT del usuario.
   - Verifica e actualiza de forma idempotente `public.profiles.welcome_email_sent`.
   - Envía el correo de bienvenida usando la API de Resend (`RESEND_API_KEY`, `EMAIL_FROM`).

3. **`turn-credentials`** (`supabase/functions/turn-credentials/index.ts`)
   - Autentica al usuario y genera credenciales efímeras TURN de Cloudflare (`CLOUDFLARE_TURN_TOKEN_ID`, `CLOUDFLARE_TURN_API_TOKEN`) para sesiones netplay P2P/relay.

## Despliegue

```bash
supabase functions deploy delete-account
supabase functions deploy send-welcome-email
supabase functions deploy turn-credentials
```

> **Seguridad:** Los secretos (`SUPABASE_SERVICE_ROLE_KEY`, `RESEND_API_KEY`, `CLOUDFLARE_TURN_API_TOKEN`) se configuran exclusivamente con `supabase secrets set` o en el dashboard de Supabase — nunca en este repositorio público.

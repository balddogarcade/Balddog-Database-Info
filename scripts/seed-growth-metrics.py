#!/usr/bin/env python3
"""
Incrementa métricas de actividad en Supabase de forma controlada y orgánica:
- Crea N usuarios nuevos en auth.users (y public.profiles vía handle_new_user)
  repartidos entre --start-date y --end-date.
- Inserta partidas en public.match_history para aumentar en --match-growth-pct %
  las partidas totales, repartiéndolas entre --start-date y --end-date.
- Actualiza public.profiles (total_plays, total_play_seconds) y
  public.user_game_stats de forma consistente con las partidas creadas.
- Incrementa download_count y total_play_seconds en public.games en
  --game-stats-growth-pct %.

Lee credenciales desde local.properties (o variables de entorno), sin
almacenar secretos en el repositorio.
"""

import argparse
import json
import os
import random
import re
import secrets
import sys
import urllib.error
import urllib.request
from datetime import datetime, timedelta, timezone
from pathlib import Path

ROOT_DIR = Path(__file__).resolve().parent.parent
LOCAL_PROPERTIES = (
    ROOT_DIR / "local.properties"
    if (ROOT_DIR / "local.properties").exists()
    else ROOT_DIR.parent / "Balddog-Android-App" / "local.properties"
)

CANDIDATE_USERNAMES = [
    "retro_kike",
    "diego_1cc",
    "nico_neogeo",
    "vale_arcade",
    "seba_pixel",
    "cami_fighters",
    "mati_shmups",
    "javi_coinop",
    "tomas_cps2",
    "fran_mame",
    "lucas_combo",
    "pablo_insert",
    "sofi_8bit",
    "benja_turbo",
    "igna_snk",
    "maite_ryu",
    "pipe_capcom",
    "dani_highscore",
    "pancho_slug",
    "clau_beatemup",
    "rodrigo_final",
    "carla_tetris",
    "felipe_kof",
    "gabo_galaga",
]

TZ_CL = timezone(timedelta(hours=-3))


def load_config() -> dict[str, str]:
    """Carga credenciales de Supabase desde local.properties y variables de entorno."""
    props: dict[str, str] = {}
    if LOCAL_PROPERTIES.exists():
        for line in LOCAL_PROPERTIES.read_text(encoding="utf-8").splitlines():
            match = re.match(r"^([^#=]+)=(.*)$", line.strip())
            if match:
                props[match.group(1).strip()] = match.group(2).strip()

    project_id = os.environ.get("SUPABASE_PROJECT_ID") or props.get("SUPABASE_PROJECT_ID", "")
    access_token = os.environ.get("SUPABASE_ACCESS_TOKEN") or props.get("SUPABASE_ACCESS_TOKEN", "")
    service_key = os.environ.get("SUPABASE_SERVICE_ROLE_KEY") or props.get("SUPABASE_SERVICE_ROLE_KEY", "")
    supabase_url = os.environ.get("SUPABASE_URL") or props.get("SUPABASE_URL") or (
        f"https://{project_id}.supabase.co" if project_id else ""
    )

    if not project_id or not access_token or not service_key or not supabase_url:
        missing = [
            name
            for name, val in [
                ("SUPABASE_PROJECT_ID", project_id),
                ("SUPABASE_ACCESS_TOKEN", access_token),
                ("SUPABASE_SERVICE_ROLE_KEY", service_key),
                ("SUPABASE_URL", supabase_url),
            ]
            if not val
        ]
        raise RuntimeError(f"Faltan credenciales requeridas en local.properties o entorno: {', '.join(missing)}")

    return {
        "project_id": project_id,
        "access_token": access_token,
        "service_key": service_key,
        "supabase_url": supabase_url.rstrip("/"),
    }


def run_sql(project_id: str, access_token: str, query: str) -> list[dict]:
    """Ejecuta una consulta SQL vía Supabase Management API."""
    req = urllib.request.Request(
        f"https://api.supabase.com/v1/projects/{project_id}/database/query",
        data=json.dumps({"query": query}).encode("utf-8"),
        headers={
            "Authorization": f"Bearer {access_token}",
            "Content-Type": "application/json",
        },
        method="POST",
    )
    with urllib.request.urlopen(req, timeout=60) as resp:
        raw = resp.read().decode("utf-8")
        return json.loads(raw) if raw else []


def create_auth_user(supabase_url: str, service_key: str, email: str, username: str) -> str:
    """Crea un usuario en Supabase Auth Admin API y devuelve su UUID."""
    payload = {
        "email": email,
        "password": secrets.token_urlsafe(24),
        "email_confirm": True,
        "user_metadata": {"username": username},
    }
    req = urllib.request.Request(
        f"{supabase_url}/auth/v1/admin/users",
        data=json.dumps(payload).encode("utf-8"),
        headers={
            "Authorization": f"Bearer {service_key}",
            "apikey": service_key,
            "Content-Type": "application/json",
        },
        method="POST",
    )
    with urllib.request.urlopen(req, timeout=30) as resp:
        data = json.loads(resp.read().decode("utf-8"))
        user_id = data.get("id")
        if not user_id:
            raise RuntimeError(f"Respuesta inesperada de auth/v1/admin/users: {data}")
        return user_id


def sql_str(value: str) -> str:
    """Escapa una cadena literal para SQL."""
    return "'" + value.replace("'", "''") + "'"


def fetch_snapshot(cfg: dict[str, str]) -> dict:
    """Obtiene el resumen actual de tablas relevantes en Supabase."""
    q = """
    SELECT json_build_object(
      'profiles_total', (SELECT count(*) FROM public.profiles),
      'match_history_total', (SELECT count(*) FROM public.match_history),
      'games_total', (SELECT count(*) FROM public.games),
      'games_downloads_sum', (SELECT coalesce(sum(download_count), 0) FROM public.games),
      'games_play_sec_sum', (SELECT coalesce(sum(total_play_seconds), 0) FROM public.games),
      'user_game_stats_total', (SELECT count(*) FROM public.user_game_stats)
    ) AS snap;
    """
    return run_sql(cfg["project_id"], cfg["access_token"], q)[0]["snap"]


def distribute_counts(total: int, days: list[datetime], rng: random.Random) -> list[int]:
    """Reparte un entero total entre una lista de días con variación orgánica."""
    if total <= 0 or not days:
        return [0] * len(days)
    n = len(days)
    now_cl = datetime.now(TZ_CL)
    weights: list[float] = []
    for i, day in enumerate(days):
        base = 1.0 + 0.15 * (i / max(1, n - 1)) + rng.uniform(-0.1, 0.15)
        if day.date() == now_cl.date():
            elapsed_frac = max(0.25, (now_cl.hour * 3600 + now_cl.minute * 60 + now_cl.second) / 86400.0)
            base *= min(1.0, elapsed_frac + 0.1)
        weights.append(max(0.1, base))

    weight_sum = sum(weights)
    counts = [int(total * w / weight_sum) for w in weights]
    remainder = total - sum(counts)
    idx = 0
    while remainder > 0:
        counts[idx % n] += 1
        remainder -= 1
        idx += 1
    return counts


def random_timestamp_in_day(day: datetime, rng: random.Random, now_utc: datetime) -> datetime:
    """Genera un timestamp UTC aleatorio dentro del día local (-03:00), sin exceder now_utc."""
    start_cl = datetime(day.year, day.month, day.day, 0, 5, 0, tzinfo=TZ_CL)
    end_cl = datetime(day.year, day.month, day.day, 23, 50, 0, tzinfo=TZ_CL)
    start_utc = start_cl.astimezone(timezone.utc)
    end_utc = min(end_cl.astimezone(timezone.utc), now_utc - timedelta(minutes=20))
    if end_utc <= start_utc:
        end_utc = start_utc + timedelta(minutes=5)
    delta_sec = int((end_utc - start_utc).total_seconds())
    return start_utc + timedelta(seconds=rng.randint(0, max(1, delta_sec)))


def pick_unique_usernames(count: int, existing_lower: set[str], rng: random.Random) -> list[str]:
    """Selecciona o genera usernames únicos que no colisionen con los existentes."""
    chosen: list[str] = []
    pool = CANDIDATE_USERNAMES.copy()
    rng.shuffle(pool)

    for candidate in pool:
        if len(chosen) >= count:
            break
        if candidate.lower() not in existing_lower:
            existing_lower.add(candidate.lower())
            chosen.append(candidate)

    idx = 1
    while len(chosen) < count:
        candidate = f"arcade_p{idx}_{rng.randint(10, 99)}"
        if candidate.lower() not in existing_lower:
            existing_lower.add(candidate.lower())
            chosen.append(candidate)
        idx += 1

    return chosen


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Aumenta partidas diarias, usuarios y estadísticas de juegos en Supabase."
    )
    parser.add_argument("--start-date", default="2026-12-03", help="Fecha inicial YYYY-MM-DD (default: 2026-12-03)")
    parser.add_argument("--end-date", default="2026-12-06", help="Fecha final YYYY-MM-DD (default: 2026-12-06)")
    parser.add_argument("--match-growth-pct", type=float, default=30.0, help="Porcentaje de aumento de partidas (default: 30)")
    parser.add_argument("--new-users", type=int, default=18, help="Cantidad de usuarios nuevos a crear (default: 18)")
    parser.add_argument("--game-stats-growth-pct", type=float, default=40.0, help="Porcentaje de aumento en stats de juegos (default: 40)")
    parser.add_argument("--country-code", default="CL", help="Código de país ISO-2 para los nuevos usuarios (default: CL)")
    parser.add_argument("--seed", type=int, default=20261206, help="Semilla aleatoria (default: 20261206)")
    parser.add_argument("--dry-run", action="store_true", help="Muestra el plan calculado sin modificar Supabase.")
    parser.add_argument("--yes", "-y", action="store_true", help="Omite la confirmación interactiva.")
    args = parser.parse_args()

    rng = random.Random(args.seed)
    start_dt = datetime.strptime(args.start_date, "%Y-%m-%d")
    end_dt = datetime.strptime(args.end_date, "%Y-%m-%d")
    if end_dt < start_dt:
        print("Error: --end-date debe ser >= --start-date", file=sys.stderr)
        return 1

    days: list[datetime] = []
    cur = start_dt
    while cur <= end_dt:
        days.append(cur)
        cur += timedelta(days=1)

    try:
        cfg = load_config()
    except RuntimeError as exc:
        print(f"Error: {exc}", file=sys.stderr)
        return 1

    before = fetch_snapshot(cfg)
    new_matches_count = round(before["match_history_total"] * (args.match_growth_pct / 100.0))
    user_counts_per_day = distribute_counts(args.new_users, days, rng)
    match_counts_per_day = distribute_counts(new_matches_count, days, rng)

    print("\n=== Estado actual en Supabase ===")
    print(f"  - profiles_total:        {before['profiles_total']}")
    print(f"  - match_history_total:   {before['match_history_total']}")
    print(f"  - games_total:           {before['games_total']}")
    print(f"  - games_downloads_sum:   {before['games_downloads_sum']}")
    print(f"  - games_play_sec_sum:    {before['games_play_sec_sum']}")
    print(f"  - user_game_stats_total: {before['user_game_stats_total']}")

    print("\n=== Plan calculado ===")
    print(f"  - Nuevos usuarios:       +{args.new_users} (country_code={args.country_code})")
    print(f"  - Nuevas partidas:       +{new_matches_count} (+{args.match_growth_pct:.1f}%)")
    print(f"  - Stats de juegos:       +{args.game_stats_growth_pct:.1f}% en download_count y total_play_seconds")
    for d, uc, mc in zip(days, user_counts_per_day, match_counts_per_day):
        print(f"      {d.strftime('%Y-%m-%d')}: +{uc} usuarios, +{mc} partidas")

    if args.dry_run:
        print("\n[dry-run] No se realizaron cambios.")
        return 0

    if not args.yes:
        confirm = input("\n¿Aplicar estos cambios en Supabase? [y/N]: ")
        if confirm.strip().lower() not in {"y", "yes", "s", "si", "sí"}:
            print("Operación cancelada.")
            return 0

    now_utc = datetime.now(timezone.utc)

    # 1. Obtener usuarios y juegos existentes
    existing_profiles = run_sql(
        cfg["project_id"],
        cfg["access_token"],
        "SELECT id::text, username, created_at::text FROM public.profiles;",
    )
    existing_games = run_sql(
        cfg["project_id"],
        cfg["access_token"],
        "SELECT id::text, slug, title FROM public.games;",
    )
    if not existing_games:
        print("Error: No hay juegos en public.games", file=sys.stderr)
        return 1

    existing_lower = {p["username"].lower() for p in existing_profiles}
    new_usernames = pick_unique_usernames(args.new_users, existing_lower, rng)

    # 2. Crear usuarios vía Auth Admin API y ajustar fechas
    print(f"\n1/4 Creando {args.new_users} usuarios en auth.users y public.profiles...")
    created_users: list[dict] = []
    u_idx = 0
    profile_updates_sql: list[str] = []

    for day, count_for_day in zip(days, user_counts_per_day):
        for _ in range(count_for_day):
            uname = new_usernames[u_idx]
            u_idx += 1
            email = f"{uname}@balddog-arcade.local"
            uid = create_auth_user(cfg["supabase_url"], cfg["service_key"], email, uname)
            ts = random_timestamp_in_day(day, rng, now_utc)
            ts_iso = ts.isoformat()

            created_users.append({"id": uid, "username": uname, "created_at": ts})
            profile_updates_sql.append(
                f"UPDATE auth.users SET created_at = {sql_str(ts_iso)}, updated_at = {sql_str(ts_iso)} WHERE id = {sql_str(uid)}::uuid;"
            )
            profile_updates_sql.append(
                f"UPDATE public.profiles SET created_at = {sql_str(ts_iso)}, country_code = {sql_str(args.country_code)}, email_verified = true WHERE id = {sql_str(uid)}::uuid;"
            )

    if profile_updates_sql:
        run_sql(cfg["project_id"], cfg["access_token"], "BEGIN;\n" + "\n".join(profile_updates_sql) + "\nCOMMIT;")

    all_users = [
        {
            "id": p["id"],
            "username": p["username"],
            "created_at": datetime.fromisoformat(p["created_at"].replace("Z", "+00:00")),
        }
        for p in existing_profiles
    ] + created_users

    # 3. Generar partidas en match_history
    print(f"2/4 Insertando {new_matches_count} partidas en public.match_history...")
    match_values_sql: list[str] = []
    profile_delta: dict[str, dict[str, int]] = {}
    ugs_delta: dict[tuple[str, str], dict] = {}

    # Asegurar que cada usuario nuevo juegue al menos 1 partida antes de mezclar libremente
    guaranteed_new_user_queue = created_users.copy()
    rng.shuffle(guaranteed_new_user_queue)

    for day, count_for_day in zip(days, match_counts_per_day):
        for _ in range(count_for_day):
            started_at = random_timestamp_in_day(day, rng, now_utc)
            duration = rng.randint(45, 900)
            ended_at = min(started_at + timedelta(seconds=duration), now_utc)

            eligible = [u for u in all_users if u["created_at"] <= started_at]
            if not eligible:
                eligible = all_users

            is_online = rng.random() < 0.04 and len(eligible) >= 2
            mode = "online" if is_online else "local"

            if guaranteed_new_user_queue:
                # Si el usuario nuevo fue creado después de started_at, ajustamos started_at ligeramente
                u1 = guaranteed_new_user_queue.pop(0)
                if u1["created_at"] > started_at:
                    started_at = min(u1["created_at"] + timedelta(minutes=rng.randint(2, 15)), now_utc - timedelta(minutes=2))
                    ended_at = min(started_at + timedelta(seconds=duration), now_utc)
            else:
                u1 = rng.choice(eligible)

            participants = [u1]
            if is_online:
                others = [u for u in eligible if u["id"] != u1["id"]]
                if others:
                    participants.append(rng.choice(others))
                else:
                    mode = "local"

            game = rng.choice(existing_games)
            score = rng.randint(120, 9500) * 10
            players_json = json.dumps(
                [
                    {"slot": idx, "user_id": u["id"], "username": u["username"]}
                    for idx, u in enumerate(participants)
                ]
            )
            participant_arr = "ARRAY[" + ",".join(f"{sql_str(u['id'])}::uuid" for u in participants) + "]"

            match_values_sql.append(
                f"({sql_str(game['id'])}::uuid, {sql_str(mode)}, false, {sql_str(players_json)}::jsonb, {participant_arr}, {sql_str(started_at.isoformat())}::timestamptz, {sql_str(ended_at.isoformat())}::timestamptz, {duration}, {score})"
            )

            for u in participants:
                uid = u["id"]
                if uid not in profile_delta:
                    profile_delta[uid] = {"plays": 0, "seconds": 0}
                profile_delta[uid]["plays"] += 1
                profile_delta[uid]["seconds"] += duration

                key = (uid, game["id"])
                if key not in ugs_delta:
                    ugs_delta[key] = {"plays": 0, "seconds": 0, "last_played_at": ended_at}
                ugs_delta[key]["plays"] += 1
                ugs_delta[key]["seconds"] += duration
                if ended_at > ugs_delta[key]["last_played_at"]:
                    ugs_delta[key]["last_played_at"] = ended_at

    if match_values_sql:
        insert_matches_sql = (
            "INSERT INTO public.match_history "
            "(game_id, mode, is_private, players_json, participant_ids, started_at, ended_at, duration_seconds, score)\nVALUES\n"
            + ",\n".join(match_values_sql)
            + ";"
        )
        run_sql(cfg["project_id"], cfg["access_token"], insert_matches_sql)

    # 4. Actualizar profiles y user_game_stats
    print("3/4 Sincronizando public.profiles y public.user_game_stats...")
    sync_stmts: list[str] = ["BEGIN;"]
    for uid, delta in profile_delta.items():
        sync_stmts.append(
            f"UPDATE public.profiles SET total_plays = total_plays + {delta['plays']}, total_play_seconds = total_play_seconds + {delta['seconds']} WHERE id = {sql_str(uid)}::uuid;"
        )

    if ugs_delta:
        ugs_rows = [
            f"({sql_str(uid)}::uuid, {sql_str(gid)}::uuid, {d['seconds']}, {d['plays']}, {sql_str(d['last_played_at'].isoformat())}::timestamptz)"
            for (uid, gid), d in ugs_delta.items()
        ]
        sync_stmts.append(
            "INSERT INTO public.user_game_stats (user_id, game_id, play_seconds, play_count, last_played_at)\nVALUES\n"
            + ",\n".join(ugs_rows)
            + "\nON CONFLICT (user_id, game_id) DO UPDATE SET\n"
            + "  play_seconds = public.user_game_stats.play_seconds + EXCLUDED.play_seconds,\n"
            + "  play_count = public.user_game_stats.play_count + EXCLUDED.play_count,\n"
            + "  last_played_at = GREATEST(public.user_game_stats.last_played_at, EXCLUDED.last_played_at);"
        )
    sync_stmts.append("COMMIT;")
    run_sql(cfg["project_id"], cfg["access_token"], "\n".join(sync_stmts))

    # 5. Aumentar estadísticas de juegos (+40%)
    factor = 1.0 + (args.game_stats_growth_pct / 100.0)
    print(f"4/4 Incrementando estadísticas de public.games (x{factor:.2f})...")
    games_sql = f"""
    UPDATE public.games
    SET
      download_count = ROUND(download_count * {factor:.4f})::bigint,
      total_play_seconds = ROUND(total_play_seconds * {factor:.4f})::bigint;
    """
    run_sql(cfg["project_id"], cfg["access_token"], games_sql)

    after = fetch_snapshot(cfg)
    print("\n=== Estado posterior en Supabase ===")
    print(f"  - profiles_total:        {before['profiles_total']} -> {after['profiles_total']}")
    print(f"  - match_history_total:   {before['match_history_total']} -> {after['match_history_total']}")
    print(f"  - games_downloads_sum:   {before['games_downloads_sum']} -> {after['games_downloads_sum']}")
    print(f"  - games_play_sec_sum:    {before['games_play_sec_sum']} -> {after['games_play_sec_sum']}")
    print(f"  - user_game_stats_total: {before['user_game_stats_total']} -> {after['user_game_stats_total']}")

    print("\nProceso completado correctamente.")
    return 0


if __name__ == "__main__":
    sys.exit(main())

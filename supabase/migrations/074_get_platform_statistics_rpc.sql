-- 074_get_platform_statistics_rpc.sql
-- Expone estadísticas agregadas públicas para la pestaña Estadísticas de /rankings:
-- - countries: conteo de jugadores no anónimos por country_code
-- - player_points: arreglo de global_points de jugadores no anónimos para calcular rangos
-- - daily_matches: serie continua de los últimos p_days días desde public.match_history (incluye salas privadas en el conteo agregado)

create or replace function public.get_platform_statistics(p_days integer default 30)
returns jsonb
language sql
stable
security definer
set search_path = public, pg_temp
as $$
    with days as (
        select generate_series(
            (current_date - (least(greatest(coalesce(p_days, 30), 1), 90) - 1) * interval '1 day')::date,
            current_date,
            interval '1 day'
        )::date as day
    ),
    daily as (
        select
            d.day::text as date,
            count(m.id)::integer as count
        from days d
        left join public.match_history m
          on coalesce(m.ended_at, m.started_at)::date = d.day
        group by d.day
        order by d.day asc
    ),
    countries as (
        select
            coalesce(nullif(upper(btrim(p.country_code)), ''), 'UNKNOWN') as country_code,
            count(*)::integer as count
        from public.profiles p
        where p.is_anonymous = false
        group by 1
        order by 2 desc, 1 asc
    ),
    points as (
        select coalesce(s.global_points, 0)::bigint as global_points
        from public.profiles p
        left join public._compute_user_global_stats() s on s.user_id = p.id
        where p.is_anonymous = false
    )
    select jsonb_build_object(
        'countries', coalesce((select jsonb_agg(to_jsonb(c)) from countries c), '[]'::jsonb),
        'player_points', coalesce((select jsonb_agg(pt.global_points) from points pt), '[]'::jsonb),
        'daily_matches', coalesce((select jsonb_agg(to_jsonb(d)) from daily d), '[]'::jsonb)
    );
$$;

revoke all on function public.get_platform_statistics(integer) from public;
grant execute on function public.get_platform_statistics(integer) to anon, authenticated;

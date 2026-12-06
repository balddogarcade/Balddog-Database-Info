-- Migración 078: RPC pública paginada para listar todas las repeticiones 1CC públicas
-- ordenada de más nueva a más antigua (para scroll infinito en /rankings/?tab=replays).

create or replace function public.get_public_replays(
    p_limit integer default 24,
    p_offset integer default 0
)
returns jsonb
language sql
stable
security definer
set search_path = public, pg_temp
as $$
    select coalesce((
        select jsonb_agg(row_to_json(r))
        from (
            select
                hs.id,
                hs.score,
                hs.replay_path,
                hs.replay_size_bytes,
                coalesce(hs.verification_status, 'unverified') as verification_status,
                hs.updated_at as achieved_at,
                p.username,
                p.country_code,
                p.avatar_seed,
                g.slug as game_slug,
                g.title as game_title,
                g.system,
                g.rom_filename,
                g.ipfs_cid,
                g.size_bytes,
                g.sha256,
                g.crc32,
                case
                    when b.id is not null then jsonb_build_object(
                        'rom_filename', b.filename,
                        'ipfs_cid', b.ipfs_cid,
                        'size_bytes', b.size_bytes
                    )
                    else null
                end as bios,
                case
                    when pg.id is not null then jsonb_build_object(
                        'rom_filename', pg.rom_filename,
                        'ipfs_cid', pg.ipfs_cid,
                        'size_bytes', pg.size_bytes
                    )
                    else null
                end as parent
            from public.high_scores hs
            join public.profiles p on p.id = hs.user_id
            join public.games g on g.id = hs.game_id
            left join public.game_bios b on b.id = g.bios_id
            left join public.games pg on pg.id = g.parent_game_id
            where p.is_anonymous = false
              and p.is_private = false
              and hs.replay_path is not null
              and length(btrim(hs.replay_path)) > 0
              and coalesce(hs.verification_status, 'unverified') in ('pending', 'verifying', 'verified')
            order by hs.updated_at desc, hs.id desc
            limit greatest(1, least(coalesce(p_limit, 24), 60))
            offset greatest(0, coalesce(p_offset, 0))
        ) r
    ), '[]'::jsonb);
$$;

revoke all on function public.get_public_replays(integer, integer) from public;
grant execute on function public.get_public_replays(integer, integer) to anon, authenticated;

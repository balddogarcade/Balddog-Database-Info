-- Fix score_config for Warriors of Fate (wof, CPS1)
-- Replace unstable state byte (0x654F) with deterministic P1 active flag (0x7F8B=1 / 0x7F8B=0).
UPDATE public.games
SET score_config = jsonb_build_object(
    'lboard', 'STA:0xH7F8B=1::CAN:0=1::SUB:0xH7F8B=0::VAL:A:b0x 7F8C*10000_M:b0x 7F8E',
    'verified', true,
    'max_valid_score', 99999990
)
WHERE slug = 'wof';

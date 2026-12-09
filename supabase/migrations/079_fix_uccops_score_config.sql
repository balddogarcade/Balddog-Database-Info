-- Fix score_config for Undercover Cops (uccops, Irem M92)
-- Replace unstable Video/Sprite RAM guard (0x218DE=128) with deterministic
-- CPU V33 Work RAM active-game flag (0x14DDA=1) and valid lives/energy bounds
-- (0x14E3B<=10, 0x1117E<=100) to exclude boot RAM test (121..142) and attract demo.
UPDATE public.games
SET score_config = jsonb_build_object(
    'lboard', 'STA:0xH14E3B>0_0xH14E3B<=10_0xH1117E>0_0xH1117E<=100_0xH14DDA=1::CAN:0=1::SUB:0xH14E3B=0_0xH1117E=0::VAL:A:b0xH14E37*1000000_A:b0xH14E36*10000_A:b0xH14E35*100_M:b0xH14E34',
    'max_valid_score', 99999999,
    'verified', true
)
WHERE slug = 'uccops';

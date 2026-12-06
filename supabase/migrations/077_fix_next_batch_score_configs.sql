-- 077_fix_next_batch_score_configs.sql
-- Corrige las expresiones rcheevos (STA/SUB/VAL) de darkseal, nrallyx, prehisle y slammast en public.games.

UPDATE public.games
SET score_config = jsonb_build_object(
    'lboard', 'STA:0xH0030>0::CAN:0=1::SUB:0xH0030=0::VAL:A:b0xH0033*100000_A:b0xH0034*1000_M:b0xH0035*10',
    'verified', true,
    'max_valid_score', 99999990
)
WHERE slug = 'darkseal';

UPDATE public.games
SET score_config = jsonb_build_object(
    'lboard', 'STA:0xH0821=2_0xH08A3=48::CAN:0=1::SUB:0xH0821=0::VAL:Q:0xH08A1>9_Q:0xH08A2<=9_M:0xH08A2*10$Q:0xH08A0>9_Q:0xH08A1<=9_Q:0xH08A2<=9_A:0xH08A1*100_M:0xH08A2*10$Q:0xH08A0<=9_Q:0xH08A1<=9_Q:0xH08A2<=9_A:0xH089E*100000_A:0xH089F*10000_A:0xH08A0*1000_A:0xH08A1*100_M:0xH08A2*10',
    'verified', true,
    'max_valid_score', 9999990
)
WHERE slug = 'nrallyx';

UPDATE public.games
SET score_config = jsonb_build_object(
    'lboard', 'STA:0xH0050=16::CAN:0=1::SUB:0xH0050!=16::VAL:A:b0xH0030*100000_A:b0xH0032*1000_M:b0xH0034*10',
    'verified', true,
    'max_valid_score', 99999990
)
WHERE slug = 'prehisle';

UPDATE public.games
SET score_config = jsonb_build_object(
    'lboard', 'STA:0xH8D62=17::CAN:0=1::SUB:0xH8D62=0::VAL:A:b0x 915C*10000_M:b0x 915E',
    'verified', true,
    'max_valid_score', 99999990
)
WHERE slug = 'slammast';

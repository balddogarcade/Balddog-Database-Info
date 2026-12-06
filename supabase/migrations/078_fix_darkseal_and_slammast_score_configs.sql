-- Fix Dark Seal (darkseal) score byte mapping & active state flag,
-- and Saturday Night Slam Masters (slammast) active match lifecycle flags.
--
-- Dark Seal (FBNeo 68000 word-swapped RAM):
--   - 0x0033 (BCD) = 100,000s & 1,000,000s
--   - 0x0032 (BCD) = 1,000s & 10,000s (previously 0x0034 was used, capping score at 900)
--   - 0x0035 (BCD) = 10s & 100s
--   - 0x001B       = 0 in attract/character select, 1 in active gameplay, 0 on Game Over
--
-- Saturday Night Slam Masters:
--   - 0x8140       = 1 from match start through combat, 0 on Continue/Game Over
--   - 0x92DC       = 0/1 in attract/COM-vs-COM demos, >1 (3/7) in active 1P match
--   - 0x915C..915F = 32-bit BCD score (updates immediately on hit)

UPDATE public.games
SET score_config = jsonb_build_object(
    'lboard', 'STA:0xH001B=1::CAN:0=1::SUB:0xH001B=0::VAL:A:b0xH0033*100000_A:b0xH0032*1000_M:b0xH0035*10',
    'verified', true,
    'max_valid_score', 99999990
)
WHERE slug = 'darkseal';

UPDATE public.games
SET score_config = jsonb_build_object(
    'lboard', 'STA:0xH8140=1_0xH92DC>1::CAN:0=1::SUB:0xH8140=0::VAL:A:b0x 915C*10000_M:b0x 915E',
    'verified', true,
    'max_valid_score', 99999990
)
WHERE slug = 'slammast';

-- 079_fix_pang_score_config.sql
-- Corrige VAL en score_config de Pang (pang): el puntaje P1 usa 3 bytes BCD (0x023D..0x023F * 10).
-- El byte adyacente 0x023C no forma parte del puntaje y al valer 0x01 en juego avanzado sumaba 10,000,000.

UPDATE public.games
SET score_config = jsonb_build_object(
    'lboard', 'STA:0xH000A=1_0xH1B50=1::CAN:0=1::SUB:0xH000A=0::VAL:A:b0xH023D*100000_A:b0xH023E*1000_M:b0xH023F*10',
    'verified', true,
    'max_valid_score', 9999999
)
WHERE slug = 'pang';

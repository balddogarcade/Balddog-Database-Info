-- Corrige la extracción de puntaje u32_sw (68000) de Tetris Plus 2 (tetrisp2).
-- 0x0A216 contiene la palabra alta (16-bit) y 0x0A218 la palabra baja (16-bit).
UPDATE public.games
SET
  score_config = '{"lboard": "STA:0xH0A0FE=1::CAN:0=1::SUB:0xH0A0FE=0::VAL:A:0x 0A216*65536_M:0x 0A218", "verified": true, "max_valid_score": 99999999}'::jsonb,
  max_valid_score = 99999999
WHERE slug = 'tetrisp2';

-- Limpia puntajes/replays previos de tetrisp2 grabados con la expresión truncada (0xX0A218).
DELETE FROM public.high_scores
WHERE game_id = (SELECT id FROM public.games WHERE slug = 'tetrisp2');

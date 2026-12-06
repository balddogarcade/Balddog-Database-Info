-- 076_clean_next_batch_titles.sql
-- Limpia los títulos públicos de next_batch eliminando sufijos de región/revisión (se conserva adb_title original).

UPDATE public.games SET title = 'After Burner II' WHERE slug = 'aburner2';
UPDATE public.games SET title = 'Dark Seal' WHERE slug = 'darkseal';
UPDATE public.games SET title = 'Prehistoric Isle in 1930' WHERE slug = 'prehisle';
UPDATE public.games SET title = 'Saturday Night Slam Masters' WHERE slug = 'slammast';
UPDATE public.games SET title = 'Warriors of Fate' WHERE slug = 'wof';

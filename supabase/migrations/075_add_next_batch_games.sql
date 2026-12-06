-- 075_add_next_batch_games.sql
-- Agrega aburner2, darkseal, nrallyx, prehisle, slammast y wof a public.games con score_config 1CC verificado.

INSERT INTO public.games (
    slug, title, system, rom_filename, ipfs_cid, sha256, crc32, size_bytes,
    max_players, is_coop, cover_url, max_valid_score, score_config,
    game_name, adb_title, short_title, manufacturer, year, genre, serie,
    players, nplayers, emulator_name, input_controls, input_buttons, buttons_colors,
    history, history_copyright_long, youtube_video_id,
    url_image_ingame, url_image_title, url_image_marquee, url_image_cabinet, url_image_flyer, url_icon
) VALUES (
    'aburner2', 'After Burner II (VER 2.00, deluxe/upright)', 'Arcade', 'aburner2.zip', 'QmR4TxNJW5fjcoWpMYRPqa2Edsn8Ymo3ynXv9NTA7cX3XS', 'b659794ec8ea041c2b9f3593ea0adf805a14f117479dc5e922c216210ce915fd', 'c1a5e833', 1548376,
    1, false, 'https://ypsienauihfrzesknwvt.supabase.co/storage/v1/object/public/covers/aburner2.webp', 99999990, '{"lboard": "STA:0xH218E0>=1::CAN:0=1::SUB:0xH218E0=0::VAL:A:b0x 21884*100000_M:b0x 21886*10", "verified": true, "max_valid_score": 99999990}'::jsonb,
    'aburner2', 'After Burner II (VER 2.00, deluxe/upright)', 'After Burner II', 'Sega', '1987', 'Shooter / Flying (chase view)', 'After Burner',
    1, '1P', 'Mame 0.289 (jul-31 2026)', 'joystick (analog)', 2, 'P1_BUTTON1:Red:Fire;P1_BUTTON2:Red:Vulcan;P1_BUTTON3:Red:Unknown;P1_STICK:Black:;P1_AD_STICK_Y_EXT::Down;P1_AD_STICK_Y::Up;P1_AD_STICK_X_EXT::Right;P1_AD_STICK_X::Left;P1_AD_STICK_Z::Slow;P1_AD_STICK_Z_EXT::Fast',
    'Arcade Video game published 39 years ago:

After Burner II (c) 1987 Sega.

After Burner is another Sega game rendered with their then-ubiquitous 3-D sprite-scaling technology; this time putting the player into the seat of a powerful F14 Tomcat jet fighter. 

Players must fight their way through 21 colourful, fast-moving stages, shooting down waves of enemy fighters while avoiding the enemy''s incoming missiles. The F14 is equipped with a machine gun and a limited number of homing missiles. The gun has infinite ammunition and targeting is achieved by maneuvering the Tomcat so that the targeting cursor situated just in front of the jet is placed over an enemy fighter. 

To deploy missiles, the player must first ''lock-on'' to the target, a sound will indicate that the lock has taken place and missiles should then be fired, these will home in on and destroy the locked-on enemy fighter. 

Missile stocks are replenished at the end of every 2nd stage, either by the appearance of a large support plane that automatically links up with the player''s jet fighter, or by landing on a military airstrip - which again happens automatically. 

After Burner''s straightforward shoot-em-up gameplay is simple and repetitive, but the game''s incredible visuals ensured its success.

- TECHNICAL -

Deluxe cabinet dimensions: 80" (203cm) Deep x 53" (135cm) Wide x 69" (175cm) High. Weight: 800 lbs (362 kg)
Upright cabinet dimensions: 24,8" (63cm) Deep x 33,9" (86cm) Wide x 72,8" (185cm) High. Weight: 273 lbs (124 kg)

Sega X Board hardware
Game ID: 834-6335-02

Main CPU: (2x) Motorola 68000 (@ 12.5 Mhz)
Sound CPU: Zilog Z80 (@ 4 Mhz)
Sound Chips: Yamaha YM2151 (@ 4 Mhz), Sega (@ 4 Mhz)

Screen orientation: Horizontal
Video resolution: 320 x 224 pixels
Screen refresh: 60.00 Hz
Palette colors: 24576

Players: 1
Control: stick
Buttons: 2

- TRIVIA -

After Burner II was released in October 1987.

After Burner II was originally planned to have a World War II theme and be a realistic flight sim, but the idea was dropped because Yu Suzuki stated that ''it would not have fit the arcade scene.'' A pure dogfighter was not his intention.

ABII is essentially the same game as "After Burner", but there are a few differences, mainly the fact that it is possible to control your plane speed.

In the cut-scenes that show your jet fighter landing on a landing strip in order to reload the missile supply, there are some special vehicles that will make a cameo appearance. In the first landing, you''ll see a man riding the motorcycle from "Hang-On". and in the second landing, you''ll see the famous Ferrari Testarossa-like car from "Out Run".

David Hernly holds the record for this game with 2,215,620 points on June 1, 2008.

Soundtrack album releases:
After Burner II (MJCAX-00007) (Marvelous Entertainment)
SEGA AGES SOUND TRACK THE BEST PLUS [PS2 SEGA AGES 2500 Series] (KDSD-00051~2)
After Burner 20th Anniversary Box (29/11/2007)

An ABII unit appears in the 1991 movie ''Terminator 2 - Judgment Day''.

- STAFF -

Designed by: Yu Suzuki (YU.), Satoshi Mifune
Music by: Hiroshi Miyauchi (HIR)
Staff: (KIM), (BIN), (SAD), (KEY), (Y.N)

- PORTS -

* CONSOLES:
[JP] Nintendo Famicom (Mar. 30, 1989) "After Burner [Model SS13-6200]"
[US] Nintendo NES (1989) "After Burner [Model TGN-011-AB]"
[JP] Sega Mega Drive (Mar. 20, 1990) "After Burner II [Model T-17013]"
[JP] NEC PC-Engine (Sep. 28, 1990) "After Burner II [Model NAPH-1011]"
[JP] Sega Super 32X (Jan. 13, 1995) "After Burner Complete [Model GM-4006]"
[US] Sega Genesis 32X (???. ??, 1995) "After Burner [Model 84507]"
[EU] Sega Mega Drive 32X (???. ??, 1995) "After Burner Complete [Model 84507-50]"
[JP] Sega Saturn (Sep. 27, 1996) "After Burner II [Sega Ages] [Model GS-9109]"
[JP] Sega Dreamcast (Dec. 20, 2001) "Yu Suzuki Game Works Vol.1 [Model ASP001]"
[JP] Sony PS2 (Mar. 18, 2004) "After Burner II [Sega Ages 2500 Vol.10] [Model SLPM-62446]"

* COMPUTERS:
FM Towns PC (1987) "After Burner"
Commodore C64 (1988)
Atari ST (1988)
[EU] Amstrad CPC (1988)
[EU] MSX (1988)
Commodore Amiga (1989) "After Burner"
Sinclair ZX Spectrum (1989)
[JP] Sharp X68000 (Apr, 26, 1989) "After Burner [Model DP-3205010]"
[US] PC [MS-DOS, 3.5" Disks] (1989) "After Burner"
Commodore Amiga (1990) "Amiga Champions"
Commodore C64 (1990) "100% Dynamite"
Sinclair ZX Spectrum (1990) "100% Dynamite"

* OTHERS:
LCD handheld game (1989) by Tiger Electronics.
LCD tabletop game (1989) by Tiger Electronics: 18 different levels of play.

- SERIES -

1. After Burner [Upright model] (1987, AC)
2. After Burner II (1987, AC)
3. G-Loc - Air Battle (1990, AC)
4. R360 - G-Loc Air Battle (1990, AC)
5. Strike Fighter (1991, AC)
6. Sky Target (1995, AC)
7. Sega Strike Fighter [Standard model] (2000, AC)
8. After Burner Climax (2006, AC)
9. After Burner - Black Falcon (2007, PSP)

- CONTRIBUTE -

Edit this entry: https://www.arcade-history.com/game/40/?o=2', 'Information provided by
Arcade History
http://www.arcade-history.com
(C) Copyright Alexis Bousiges', 'QXWMmmYc4JE',
    'https://gateway.pinata.cloud/ipfs/QmbrLBcXyGo9kW9vouFTXtyvwzvnDTZ3JCCTk5vwRkR6X3', 'https://gateway.pinata.cloud/ipfs/QmbbqMCqqFuGR3ZKKE4gHeAT4CF1Pvb4urUYnhStD5Gmtz', 'https://gateway.pinata.cloud/ipfs/QmXPaTwVRskda3UL15Ro9FTV8Z7f11aKGr1eEGwLgjH5Gz', 'https://gateway.pinata.cloud/ipfs/QmTeKd17WcB19jGU2XzTQhotpGi8TXodrxVNRydh9puQR8', 'https://gateway.pinata.cloud/ipfs/QmNakHYLT1PpqBmr2YHTK1Hzn7Y9uNzzjWwSPx2uqnwVaY', 'https://gateway.pinata.cloud/ipfs/QmUwAM4DGXMnh2RudrVAzGU2yFhgCjnpJGBqcHqJme16yW'
)
ON CONFLICT (slug) DO UPDATE SET
    title = EXCLUDED.title,
    system = EXCLUDED.system,
    rom_filename = EXCLUDED.rom_filename,
    ipfs_cid = EXCLUDED.ipfs_cid,
    sha256 = EXCLUDED.sha256,
    crc32 = EXCLUDED.crc32,
    size_bytes = EXCLUDED.size_bytes,
    max_players = EXCLUDED.max_players,
    is_coop = EXCLUDED.is_coop,
    cover_url = EXCLUDED.cover_url,
    max_valid_score = EXCLUDED.max_valid_score,
    score_config = EXCLUDED.score_config,
    game_name = EXCLUDED.game_name,
    adb_title = EXCLUDED.adb_title,
    short_title = EXCLUDED.short_title,
    manufacturer = EXCLUDED.manufacturer,
    year = EXCLUDED.year,
    genre = EXCLUDED.genre,
    serie = EXCLUDED.serie,
    players = EXCLUDED.players,
    nplayers = EXCLUDED.nplayers,
    emulator_name = EXCLUDED.emulator_name,
    input_controls = EXCLUDED.input_controls,
    input_buttons = EXCLUDED.input_buttons,
    buttons_colors = EXCLUDED.buttons_colors,
    history = EXCLUDED.history,
    history_copyright_long = EXCLUDED.history_copyright_long,
    youtube_video_id = EXCLUDED.youtube_video_id,
    url_image_ingame = EXCLUDED.url_image_ingame,
    url_image_title = EXCLUDED.url_image_title,
    url_image_marquee = EXCLUDED.url_image_marquee,
    url_image_cabinet = EXCLUDED.url_image_cabinet,
    url_image_flyer = EXCLUDED.url_image_flyer,
    url_icon = EXCLUDED.url_icon;

INSERT INTO public.games (
    slug, title, system, rom_filename, ipfs_cid, sha256, crc32, size_bytes,
    max_players, is_coop, cover_url, max_valid_score, score_config,
    game_name, adb_title, short_title, manufacturer, year, genre, serie,
    players, nplayers, emulator_name, input_controls, input_buttons, buttons_colors,
    history, history_copyright_long, youtube_video_id,
    url_image_ingame, url_image_title, url_image_marquee, url_image_cabinet, url_image_flyer, url_icon
) VALUES (
    'darkseal', 'Dark Seal (World revision 3)', 'Arcade', 'darkseal.zip', 'QmNV3WSf3noxiwBMB96Jr4sHuNSqVh6NwBQRsixYhhQqeL', '9f011125fc70cfa76699fe408043b10409e5e55c9acef786b908e4906b73f194', 'e2409900', 1185668,
    2, true, 'https://ypsienauihfrzesknwvt.supabase.co/storage/v1/object/public/covers/darkseal.webp', 99999990, '{"lboard": "STA:0xH0036=6_0xH0037=2::CAN:0=1::SUB:0xH0036=0::VAL:A:b0xH0033*100000_A:b0xH0034*1000_M:b0xH0035*10", "verified": true, "max_valid_score": 99999990}'::jsonb,
    'darkseal', 'Dark Seal (World revision 3)', 'Dark Seal', 'Data East Corporation', '1990', 'Maze / Fighter', 'Dark Seal',
    2, '2P sim', 'Mame 0.289 (jul-31 2026)', 'joystick (8-way)', 2, 'P1_COIN:Black:;P1_START:Black:;P1_BUTTON1:Red:Attack;P1_BUTTON2:Cyan:Magic;P1_JOYSTICK:Black:;P2_COIN:Black:;P2_START:Black:;P2_BUTTON1:Red:;P2_BUTTON2:Cyan:;P2_JOYSTICK:Black:;P1_JOYSTICK_UP:Black:Up;P1_JOYSTICK_DOWN:Black:Down;P1_JOYSTICK_LEFT:Black:Left;P1_JOYSTICK_RIGHT:Black:Right',
    'Arcade Video game published 36 years ago:

Dark Seal (c) 1990 Data East Corporation.

Fantasy hack and slash game in which up to four people can play at the same time, choosing from three stock fantasy characters (Knight, Wizard and Bard) and, for some reason, a Ninja. Players must then fight their way through enemy-packed levels, plundering treasure and avoiding the game''s many traps. Gameplay is highly reminiscent of Atari''s legendary 1985 classic, "Gauntlet".

- TECHNICAL -

Game ID: MAC

Main CPU: Motorola 68000 (@ 12 Mhz)
Sound CPU: Hudson Soft HuC6280 (@ 8.055 Mhz)
Sound Chips: YM2203 (@ 4.0275 Mhz), YM2151 (@ 3.58 Mhz), (2x) OKI6295 (@ 15.255 Khz)

Players: 2
Control: 8-way joystick
Buttons: 2

- TRIVIA -

Dark Seal was released in July 1990 in Japan.

Export releases:
This game is known in US as "Gate of Doom".

Pony Canyon / Scitron released a limited-edition soundtrack album for this game (Dark Seal - PCCB-00048) on December 15, 1990.

- STAFF -

Game master: Yoshiyuki Urushibara
Main programmer: Naomi Susa
Main draphic designers: Shinji Noda, Jun Matsuda, Yoshiyuki Ishibiki
Programmers: Mentaiko, Tac. H, K. Miyazawa
Graphic designers: Masanori Tokoro, Eiko Kurihara, Ooe Marchan, Sonomi Nagao, Kazumi Minagawa, Kazunori Hashimoto, Masayuki Inoshita, H. Fuziwara, Chie Kitahara
Music composers: Hiroaki Yoshida (Maro), Tatsuya Kiuchi, Kenji Mori
Sound effects: Azusa Hara (Azusa)
Hardware: Shingo Mitsui

Special Thanks: Kazuyuki Kurata, Koji Akibayashi, Yoshi Honda, Joe Kaminkow, Yasuhiko Nomura, Shinichi Suzuki, M. Ishikawa, Iwabe Hiroyuki

Project leader: Mentaiko

- SERIES -

1. Dark Seal (1990)
2. Dark Seal II (1992)

- CONTRIBUTE -

Edit this entry: https://www.arcade-history.com/game/591/?o=2', 'Information provided by
Arcade History
http://www.arcade-history.com
(C) Copyright Alexis Bousiges', '8DNuyf9t7dU',
    'https://gateway.pinata.cloud/ipfs/QmfBRrMUjeFRWr3wsreijrgiP3p86cazUsPjzdpiuTebTN', 'https://gateway.pinata.cloud/ipfs/QmPDfqr5Kq4mwgYDEFM8iFmtnGaE7DCD9qhvgFjQn7135j', NULL, 'https://gateway.pinata.cloud/ipfs/QmQ1CkRP4XJx9H1G7g7iTurqUQq5jntEMHodbkQXgxbnwo', 'https://gateway.pinata.cloud/ipfs/QmWRtZBWLDSWKmHvWYLcvJF3v6FzHwr1Lfwhxy3hg6BrX5', 'https://gateway.pinata.cloud/ipfs/QmRLr1QRkWxJfUG63BHAMDxidb7HnFL4dqRdLCs1YLBJJh'
)
ON CONFLICT (slug) DO UPDATE SET
    title = EXCLUDED.title,
    system = EXCLUDED.system,
    rom_filename = EXCLUDED.rom_filename,
    ipfs_cid = EXCLUDED.ipfs_cid,
    sha256 = EXCLUDED.sha256,
    crc32 = EXCLUDED.crc32,
    size_bytes = EXCLUDED.size_bytes,
    max_players = EXCLUDED.max_players,
    is_coop = EXCLUDED.is_coop,
    cover_url = EXCLUDED.cover_url,
    max_valid_score = EXCLUDED.max_valid_score,
    score_config = EXCLUDED.score_config,
    game_name = EXCLUDED.game_name,
    adb_title = EXCLUDED.adb_title,
    short_title = EXCLUDED.short_title,
    manufacturer = EXCLUDED.manufacturer,
    year = EXCLUDED.year,
    genre = EXCLUDED.genre,
    serie = EXCLUDED.serie,
    players = EXCLUDED.players,
    nplayers = EXCLUDED.nplayers,
    emulator_name = EXCLUDED.emulator_name,
    input_controls = EXCLUDED.input_controls,
    input_buttons = EXCLUDED.input_buttons,
    buttons_colors = EXCLUDED.buttons_colors,
    history = EXCLUDED.history,
    history_copyright_long = EXCLUDED.history_copyright_long,
    youtube_video_id = EXCLUDED.youtube_video_id,
    url_image_ingame = EXCLUDED.url_image_ingame,
    url_image_title = EXCLUDED.url_image_title,
    url_image_marquee = EXCLUDED.url_image_marquee,
    url_image_cabinet = EXCLUDED.url_image_cabinet,
    url_image_flyer = EXCLUDED.url_image_flyer,
    url_icon = EXCLUDED.url_icon;

INSERT INTO public.games (
    slug, title, system, rom_filename, ipfs_cid, sha256, crc32, size_bytes,
    max_players, is_coop, cover_url, max_valid_score, score_config,
    game_name, adb_title, short_title, manufacturer, year, genre, serie,
    players, nplayers, emulator_name, input_controls, input_buttons, buttons_colors,
    history, history_copyright_long, youtube_video_id,
    url_image_ingame, url_image_title, url_image_marquee, url_image_cabinet, url_image_flyer, url_icon
) VALUES (
    'nrallyx', 'New Rally-X', 'Arcade', 'nrallyx.zip', 'QmZry6ky2e8AzzQgdqDvKfjrJNMgFFRAheY851D5F43iMB', 'bde8954cd105a351c865c382492e727d6f7637fe9d651be83e826b8d16352ae0', '2f653b10', 15158,
    2, false, 'https://ypsienauihfrzesknwvt.supabase.co/storage/v1/object/public/covers/nrallyx.webp', 9999990, '{"lboard": "STA:0xH01B9=1_0xH0820>=1::CAN:0=1::SUB:0xH01B9=0::VAL:Q:0xH08A1>9_Q:0xH08A2<=9_M:0xH08A2*10$Q:0xH08A0>9_Q:0xH08A1<=9_Q:0xH08A2<=9_A:0xH08A1*100_M:0xH08A2*10$Q:0xH089F>9_Q:0xH08A0<=9_Q:0xH08A1<=9_Q:0xH08A2<=9_A:0xH08A0*1000_A:0xH08A1*100_M:0xH08A2*10$Q:0xH089E>9_Q:0xH089F<=9_Q:0xH08A0<=9_Q:0xH08A1<=9_Q:0xH08A2<=9_A:0xH089F*10000_A:0xH08A0*1000_A:0xH08A1*100_M:0xH08A2*10$Q:0xH089E<=9_Q:0xH089F<=9_Q:0xH08A0<=9_Q:0xH08A1<=9_Q:0xH08A2<=9_A:0xH089E*100000_A:0xH089F*10000_A:0xH08A0*1000_A:0xH08A1*100_M:0xH08A2*10", "verified": true, "max_valid_score": 9999990}'::jsonb,
    'nrallyx', 'New Rally-X', 'New Rally-X', 'Namco', '1981', 'Maze / Driving', 'Rally X',
    2, '2P alt', 'Mame 0.289 (jul-31 2026)', 'joystick (4-way)', 1, NULL,
    'Arcade Video game published 45 years ago:

New Rally-X (c) 1981 Namco.

New Rally-X is a scrolling, overhead maze-based racing game in which the player drives a racing car around a maze and must collect ten yellow flags before the car''s fuel runs out. In-game opponents consist of red enemy cars that pursue and try to ram into and destroy the player''s car. The enemy cars are faster moving than the player''s vehicle. 

The player''s car automatically moves in whichever direction the joystick is pushed and if it runs into a wall, it will turn automatically and continue moving. To disrupt the chasing enemy cars a smoke-screen can be activated that trails behind the player''s car, causing any pursuing vehicles to crash. Activating the smoke screen uses a significant amount of fuel, so players must be careful to not overuse it.

Each maze also has rock formations and crashing into these will result in the loss of a player car. A radar display to the right-hand side of the playing area shows the relative positions of the flags, rocks and enemy vehicles. 

In addition to the standard ten flags, each maze also contains a special flag (indicated by the letter "S"). If collected, the value earned for the round''s remaining flags doubles from 100 to 200 points. If the player dies before the end of that round, the flag value is set back to 100 points and the double bonus is lost. 

The mazes also contain a ''lucky flag''. This is marked with the letter ''L'' and - providing there are still standard flags remaining - awards the player extra points for remaining fuel, after which the round will continue as normal. Upon completion of a round, bonus points are awarded based on how much fuel the player has remaining.

As players progress through the rounds, the number or pursuing enemy cars increases.

- TECHNICAL -

Main CPU: Zilog Z80 (@ 3.072 Mhz)
Sound Chips: Namco 3-channel WSG and discrete circuitry for the crash sound.

Players: up to 2 (alternate turns)
Control: 4-way joystick
Buttons: 1 (SMOKE SCREEN)

- TRIVIA -

New Rally-X was released in February 1981 in Japan and in March 1981 in the USA, but only as an upgrade kit distributed by Midway Manufacturing for "Rally-X" cabinets.

The ''Namco 1980 1st'' refers to the release of Rally-X in November 1980.

While the original "Rally-X", released under a Bally/Midway license, was a moderate hit in North America, Bally/Midway only distributed this updated version as an upgrade kit for "Rally-X" cabinets. The game appeared quite frequently in mainland Europe and the United Kingdom, mainly in the form of uncredited bootlegs. It was at least as popular as "Rally-X" in these regions, if not more so, primarily due to the game''s greater playability and abundance of bootleg board stock. 

Differences from Rally-X:
* The graphics for the cars and boundary walls have been slightly improved.
* The game has new background music, which many players have found quite enjoyable. The BGM is longer than in Rally-X. Moreover, challenging stages have separate music.
* New Rally-X shows how many cars and rocks there are before a challenging stage. The challenging stages'' brief has an information telling you the red cars won''t move until the fuel runs out.
* The stage layouts have been simplified in order to reduce dead ends that a player could become trapped in.
* The number of enemy cars that appear in each stage has been reduced.
* The addition of the Lucky flag.
* The position of the special flag is indicated on the radar by the blinking yellow dot.
* By default, you now get an extra life at 80,000 points in addition to 20,000 points.
* The number of rocks and enemy cars is indicated before each Challenging Stage.

New Rally-X is used as a loading game in "Ridge Racers" for the Sony PSP; it can also be selected as a mini-game.

- SCORING -

Collecting a flag: 100 points x the flag collected up to a maximum of 1,000 points (If you lose a life, the points awarded will reset when you start the stage over).
Special flag: Doubles points for the special flag and all flags collected thereafter until you clear the stage or lose a life. If you clear the round without losing a life, the last flag is always worth 2,000 points because it is guaranteed that at some point, you will have collected the special flag. However, losing a life will cancel the special flag''s scoring effect when you have to start the stage over.
Lucky flag: Normal flag points plus points for remaining fuel.
End of round bonus: points for remaining fuel.

- TIPS AND TRICKS -

* Your only goal is to collect all ten flags as quickly as possible. You need to pay constant attention to two things: the zoomed in view of the world that occupies most of the screen, and the radar view of the world to the right.

* The radar view provides you with two key pieces of information: the relative position of the flags in the world, and the proximity of the enemy cars to yours. Yellow dots in the radar view denote the flags'' locations, the blinking yellow dot represents the Special Flag, red dots represent the enemy cars, and the dot flashing black and gray represents you.

* The method you use for collecting the flags is of utmost importance. It is usually best to try to hop from one flag to whichever flag is closest, but the enemies will make that quite difficult to do. As a general rule, do not reverse your direction unless it is absolutely necessary and completely safe to do. If you have to choose between getting close to an enemy to pick up a nearby flag, and abandoning that flag for a farther flag, go for the farther flag. The more distance you put between you and the other cars, the safer you will remain.

* If you collect the Lucky flag last, points for remaining fuel will only be counted once. Try not to get the Lucky flag last if you''re trying for the high scores.

* In general, you will be safe off if you choose a direction to collect flags, clockwise or counter-clockwise, and stick to it throughout the duration of the stage. The smokescreen is an invaluable and incredibly tempting tool to use. But if you use it excessively, you will deplete your fuel supply very rapidly, making it more likely that you will run out of fuel before you collect all ten flags, which will almost ensure your demise.

* Challenging stages occur before each maze change, which occurs on the third round and every fourth round thereafter. In these stages, you are free to collect all of the flags without being harassed by enemy cars until your fuel runs out. However, you can still crash into parked cars and rocks, so be careful.

* Easter Egg: 
1) Enter service mode.
2) Keep B1 pressed and enter the following sequence: UP(x2), DOWN(x7), RIGHT, LEFT(x6)
3) ''(c) Namco LTD. 1980'' will be added at the bottom of the screen, even if the game was released in February 1981. This Easter egg must have been an inadvertence.

- STAFF -

Music by: Nobuyuki Ohnogi

- PORTS -

* CONSOLES: 
[JP] Sony PlayStation (nov.22, 1995) "Namco Museum Vol.1 [Model SLPS-00107]" 
[AU] Sony PlayStation (1996) "Namco Museum Vol.1" 
[US] Sony PlayStation (jul.31, 1996) "Namco Museum Vol.1 [Model SLUS-00215]" 
[EU] Sony PlayStation (aug.1996) "Namco Museum Vol.1 [Model SCES-00243]" 
[US] [EU] [JP] [AU] Microsoft XBOX 360 [XBLA] (dec.27, 2006) 
[US] Microsoft XBOX 360 [XBLA] (nov.4, 2008) "Namco Museum - Virtual Arcade [Model 21022]" 
[EU] Microsoft XBOX 360 [XBLA] (may.15, 2009) "Namco Museum - Virtual Arcade" 
[AU] Microsoft XBOX 360 [XBLA] (june.3, 2009) "Namco Museum - Virtual Arcade" 
[JP] Nintendo Wii [Virtual Console Arcade] (oct.6, 2009) 
[JP] Microsoft XBOX 360 [XBLA] (nov.5, 2009) "Namco Museum - Virtual Arcade [Model 2RD-00001]" 
[US] Nintendo Wii (nov.16, 2010) "Namco Museum Megamix" 

* HANDHELDS: 
[JP] Sony PSP (feb.24, 2005) "Namco Museum [Model ULJS-00012]" 
[KO] Sony PSP (may.2, 2005) "Namco Museum [Model UCKS-45005]": as ''New Banggor''
[US] Sony PSP (aug.23, 2005) "Namco Museum Battle Collection [Model ULUS-10035]" 
[EU] Sony PSP (dec.9, 2005) "Namco Museum Battle Collection [Model UCES-00116]" 

* COMPUTERS: 
[JP] Sharp X68000 (1988) 
[JP] PC [MS Windows, CD-ROM] (nov.28, 1997) "Namco History Vol.2" 

* OTHERS: 
[US] Arcade (1996) "Namco Classics Collection Vol.2" 
[US] Ms. Pac-Man TV Game Wireless Version (2005) by Jakk''s Pacific 
[US] Arcade Gold featuring Pac-Man (2007) by Jakk''s Pacific 
[US] Retro Arcade featuring Pac-Man (2008) by Jakk''s Pacific 
[US] Apple iPhone/iPod (aug.18, 2011) "Rally-X Rumble [Model 451084589]" 
[US] Pac-Man Connect and Play (2012) by Bandai
[US] Arcade (2018) "Pac-Man''s Pixel Bash"

- SERIES -

1. Rally-X (1980, Arcade)
2. New Rally-X (1981, Arcade)
3. Rally-X Arrangement (1996, Arcade): part of "Namco Classics Collection Vol.2"
4. New Rally-X Arrangement (2005, PSP): part of "Namco Museum Battle Collection" 
5. Rally-X Remix (2007, Wii): part of "Namco Museum Remix" 
6. Rally-X Rumble (2011, App Store)

- CONTRIBUTE -

Edit this entry: https://www.arcade-history.com/game/1757/?o=2', 'Information provided by
Arcade History
http://www.arcade-history.com
(C) Copyright Alexis Bousiges', 'FC9-lWKBduQ',
    'https://gateway.pinata.cloud/ipfs/QmRcgyzfU8eFivsFNaUrKdgnRm36rzozDSS78w2ZTpdkkG', 'https://gateway.pinata.cloud/ipfs/QmVHtf6dPELWEMvDDDdXXQTFvguJ68hEKmxbxyCMMwMrMs', 'https://gateway.pinata.cloud/ipfs/QmfRvoZd4JTjoSWmxpbWv5HBJWcvy6KkmXchpneqs4jafZ', NULL, 'https://gateway.pinata.cloud/ipfs/QmPa8izxPuUL6Yq2n3X7AGTe2n2ap3HVTDrGRjtmCMJqzP', 'https://gateway.pinata.cloud/ipfs/QmRVtmtvJS1KrscZrkL48Ghm2sSayqbPY9WCdGXrNpCbtJ'
)
ON CONFLICT (slug) DO UPDATE SET
    title = EXCLUDED.title,
    system = EXCLUDED.system,
    rom_filename = EXCLUDED.rom_filename,
    ipfs_cid = EXCLUDED.ipfs_cid,
    sha256 = EXCLUDED.sha256,
    crc32 = EXCLUDED.crc32,
    size_bytes = EXCLUDED.size_bytes,
    max_players = EXCLUDED.max_players,
    is_coop = EXCLUDED.is_coop,
    cover_url = EXCLUDED.cover_url,
    max_valid_score = EXCLUDED.max_valid_score,
    score_config = EXCLUDED.score_config,
    game_name = EXCLUDED.game_name,
    adb_title = EXCLUDED.adb_title,
    short_title = EXCLUDED.short_title,
    manufacturer = EXCLUDED.manufacturer,
    year = EXCLUDED.year,
    genre = EXCLUDED.genre,
    serie = EXCLUDED.serie,
    players = EXCLUDED.players,
    nplayers = EXCLUDED.nplayers,
    emulator_name = EXCLUDED.emulator_name,
    input_controls = EXCLUDED.input_controls,
    input_buttons = EXCLUDED.input_buttons,
    buttons_colors = EXCLUDED.buttons_colors,
    history = EXCLUDED.history,
    history_copyright_long = EXCLUDED.history_copyright_long,
    youtube_video_id = EXCLUDED.youtube_video_id,
    url_image_ingame = EXCLUDED.url_image_ingame,
    url_image_title = EXCLUDED.url_image_title,
    url_image_marquee = EXCLUDED.url_image_marquee,
    url_image_cabinet = EXCLUDED.url_image_cabinet,
    url_image_flyer = EXCLUDED.url_image_flyer,
    url_icon = EXCLUDED.url_icon;

INSERT INTO public.games (
    slug, title, system, rom_filename, ipfs_cid, sha256, crc32, size_bytes,
    max_players, is_coop, cover_url, max_valid_score, score_config,
    game_name, adb_title, short_title, manufacturer, year, genre, serie,
    players, nplayers, emulator_name, input_controls, input_buttons, buttons_colors,
    history, history_copyright_long, youtube_video_id,
    url_image_ingame, url_image_title, url_image_marquee, url_image_cabinet, url_image_flyer, url_icon
) VALUES (
    'prehisle', 'Prehistoric Isle in 1930 (World)', 'Arcade', 'prehisle.zip', 'QmRVpwratfFrFyacKp1j2LDoB4GYyN7Mb75HB4BVM35xDD', '700753486d0b9e531c6039662dabdd02f3dc53f958f846064c38ae798f38b824', 'c041a8ea', 694016,
    2, true, 'https://ypsienauihfrzesknwvt.supabase.co/storage/v1/object/public/covers/prehisle.webp', 99999990, '{"lboard": "STA:0xH0050=16::CAN:0=1::SUB:0xH0050!=16::VAL:A:b0x 980D*10000_M:b0x 980F", "verified": true, "max_valid_score": 99999990}'::jsonb,
    'prehisle', 'Prehistoric Isle in 1930 (World)', 'Prehistoric Isle in 1930', 'SNK', '1989', 'Shooter / Flying Horizontal', 'Prehistoric Isle',
    2, '2P sim', 'Mame 0.289 (jul-31 2026)', 'joystick (8-way)', 3, 'P1_COIN:White:;P1_START:White:;P1_BUTTON1:Cyan:;P1_BUTTON2:Green:;P1_JOYSTICK:Red:;P2_COIN:White:;P2_START:White:;P2_BUTTON1:Blue:;P2_BUTTON2:Green:;P2_JOYSTICK:Red:',
    'Arcade Video game published 37 years ago:

Prehistoric Isle in 1930 (c) 1989 SNK.

Export release. Game developed in Japan. See the original for more information; "Genshi-Tou 1930''s".

- TRIVIA -

Released in June 1989.

- UPDATES -

The US version is slightly different, it has the "Winners Don''t Use Drugs" logo.

- SERIES -

1. Prehistoric Isle in 1930 (1989)
2. Prehistoric Isle 2 (1999)

- CONTRIBUTE -

Edit this entry: https://www.arcade-history.com/game/2037/?o=2', 'Information provided by
Arcade History
http://www.arcade-history.com
(C) Copyright Alexis Bousiges', 'z6ND13WPusg',
    'https://gateway.pinata.cloud/ipfs/QmZRDoxwpMa2t6F8xzoTZjXe2F85zCUhC48qvCTh7NiDeY', 'https://gateway.pinata.cloud/ipfs/QmNwLTGyde8PPTYt9ErZAV613ikQR5BnQfmjzmyMuJUZku', 'https://gateway.pinata.cloud/ipfs/QmYwb8ogGiFu9FxagfiNtkgN52Wjm8a1UGvkeHPRZbqiA1', 'https://gateway.pinata.cloud/ipfs/QmX5Y6MfrnwPPXCGKbQkuBnmnSbe6SAk4VAYqsRYxCB1F4', 'https://gateway.pinata.cloud/ipfs/QmP5UegEssZDoUpddhuSZD6mTDYPjjvpwcjBRLEEmGtdnE', 'https://gateway.pinata.cloud/ipfs/QmVdHRjY8eu9ALNsHWWzsgcM7ZM1m3mGh88iqEFAXqhwor'
)
ON CONFLICT (slug) DO UPDATE SET
    title = EXCLUDED.title,
    system = EXCLUDED.system,
    rom_filename = EXCLUDED.rom_filename,
    ipfs_cid = EXCLUDED.ipfs_cid,
    sha256 = EXCLUDED.sha256,
    crc32 = EXCLUDED.crc32,
    size_bytes = EXCLUDED.size_bytes,
    max_players = EXCLUDED.max_players,
    is_coop = EXCLUDED.is_coop,
    cover_url = EXCLUDED.cover_url,
    max_valid_score = EXCLUDED.max_valid_score,
    score_config = EXCLUDED.score_config,
    game_name = EXCLUDED.game_name,
    adb_title = EXCLUDED.adb_title,
    short_title = EXCLUDED.short_title,
    manufacturer = EXCLUDED.manufacturer,
    year = EXCLUDED.year,
    genre = EXCLUDED.genre,
    serie = EXCLUDED.serie,
    players = EXCLUDED.players,
    nplayers = EXCLUDED.nplayers,
    emulator_name = EXCLUDED.emulator_name,
    input_controls = EXCLUDED.input_controls,
    input_buttons = EXCLUDED.input_buttons,
    buttons_colors = EXCLUDED.buttons_colors,
    history = EXCLUDED.history,
    history_copyright_long = EXCLUDED.history_copyright_long,
    youtube_video_id = EXCLUDED.youtube_video_id,
    url_image_ingame = EXCLUDED.url_image_ingame,
    url_image_title = EXCLUDED.url_image_title,
    url_image_marquee = EXCLUDED.url_image_marquee,
    url_image_cabinet = EXCLUDED.url_image_cabinet,
    url_image_flyer = EXCLUDED.url_image_flyer,
    url_icon = EXCLUDED.url_icon;

INSERT INTO public.games (
    slug, title, system, rom_filename, ipfs_cid, sha256, crc32, size_bytes,
    max_players, is_coop, cover_url, max_valid_score, score_config,
    game_name, adb_title, short_title, manufacturer, year, genre, serie,
    players, nplayers, emulator_name, input_controls, input_buttons, buttons_colors,
    history, history_copyright_long, youtube_video_id,
    url_image_ingame, url_image_title, url_image_marquee, url_image_cabinet, url_image_flyer, url_icon
) VALUES (
    'slammast', 'Saturday Night Slam Masters (World 930713)', 'Arcade', 'slammast.zip', 'QmSLAzcTFWGUmdJG4VVzdNmDMktw53fFZkc72E1cKwyDZo', '382b7249063022d07302fbba71461ff84a9a2811e8099af0322db85b95c8b812', '27f32f00', 6589575,
    4, true, 'https://ypsienauihfrzesknwvt.supabase.co/storage/v1/object/public/covers/slammast.webp', 99999990, '{"lboard": "STA:0xH8A36=5_0xHA096=2::CAN:0=1::SUB:0xH8A36=0::VAL:A:b0x 915C*10000_M:b0x 915E", "verified": true, "max_valid_score": 99999990}'::jsonb,
    'slammast', 'Saturday Night Slam Masters (World 930713)', 'Saturday Night Slam Masters', 'Capcom', '1993', 'Sports / Wrestling', 'Slam Masters',
    4, '4P sim', 'Mame 0.289 (jul-31 2026)', 'joystick (8-way)', 3, 'P1_COIN:White:;P1_START:White:;P1_BUTTON1:Red:;P1_BUTTON2:Blue:;P1_BUTTON3:Green:;P1_JOYSTICK:Blue:;P2_COIN:White:;P2_START:White:;P2_BUTTON1:Red:;P2_BUTTON2:Blue:;P2_BUTTON3:Green:;P2_JOYSTICK:Blue:;P3_COIN:White:;P3_START:White:;P3_BUTTON1:Red:;P3_BUTTON2:Blue:;P3_BUTTON3:Green:;P3_JOYSTICK:Blue:;P4_COIN:White:;P4_START:White:;P4_BUTTON1:Red:;P4_BUTTON2:Blue:;P4_BUTTON3:Green:;P4_JOYSTICK:Blue:',
    'Arcade Video game published 33 years ago:

Saturday Night Slam Masters (c) 1993 Capcom Company, Limited.

Export release. Game developed in Japan. For more information about the game itself, please see the original Japanese release entry; "Muscle Bomber - The Body Explosion [B-Board 91634B-2]".

- TECHNICAL -

Runs on the "CP System" hardware.
B-Board #: 91635B-2

- TRIVIA -

Saturday Night Slam Masters was released in July 1993 outside Japan. It is known in Japan as "Muscle Bomber - The Body Explosion". 

Certain wrestlers had their names changed from Japanese audiences. They are as follows:
Biff Slamkovich - Aleksey Zalazof.
Gunloc - Lucky Colt.
The Great Oni - Mysterious Budo.
El Stingray - El Stinger.
Alexander The Grater - Sheep The Royal.
King Rasta Mom - Missing IQ Gomes.
Jumbo Flap Jack - Kimala The Bouncer.
Scorpion - Astro.

- PORTS -

* CONSOLES: 
[AU] Nintendo SNES (1994) [Model SNSP-ZW] 
[US] Nintendo SNES (june.1994) [Model SNS-ZW] 
[EU] Nintendo SNES (sept.1994) [Model SNSP-ZW-EUR] 
[US] Sega Genesis (1994) 
[EU] Sega Mega Drive (1994)

- SERIES -

1. Saturday Night Slam Masters [CP-S No. 27] (1993)
2. Muscle Bomber Duo - Ultimate Team Battle [CP-S No. 28] (1993)
3. Ring of Destruction - Slammasters II [CP-S II No. 06] (1994)

- CONTRIBUTE -

Edit this entry: https://www.arcade-history.com/game/2320/?o=2', 'Information provided by
Arcade History
http://www.arcade-history.com
(C) Copyright Alexis Bousiges', 'goiQ24sk8Uc',
    'https://gateway.pinata.cloud/ipfs/QmeQEKZqNt3vEajgy1HeYJkMR8Ebm1mHVsFQNPadRckYgQ', 'https://gateway.pinata.cloud/ipfs/QmSFyNQi83YMwXYVpbg8odsfUR4nZ9KiY6zUuQENgt6aTw', 'https://gateway.pinata.cloud/ipfs/QmWo1d9MaEtxDb6YxZG3fdhJ4KeTHKTnJ8XwLErZVhhudB', 'https://gateway.pinata.cloud/ipfs/QmPLjgF8nKXdTQ6wjZm4GNsDvwUY7Q2JXsv1SmW5FkDmKM', 'https://gateway.pinata.cloud/ipfs/QmVdHXvhrX2CGiif3zZHrZBByGgtvGErvC5g8VkQuWVaiL', 'https://gateway.pinata.cloud/ipfs/QmREiCwDQYgkom2aPD4sbT1y4gJ9c3bUHKS5fUUf97GC9E'
)
ON CONFLICT (slug) DO UPDATE SET
    title = EXCLUDED.title,
    system = EXCLUDED.system,
    rom_filename = EXCLUDED.rom_filename,
    ipfs_cid = EXCLUDED.ipfs_cid,
    sha256 = EXCLUDED.sha256,
    crc32 = EXCLUDED.crc32,
    size_bytes = EXCLUDED.size_bytes,
    max_players = EXCLUDED.max_players,
    is_coop = EXCLUDED.is_coop,
    cover_url = EXCLUDED.cover_url,
    max_valid_score = EXCLUDED.max_valid_score,
    score_config = EXCLUDED.score_config,
    game_name = EXCLUDED.game_name,
    adb_title = EXCLUDED.adb_title,
    short_title = EXCLUDED.short_title,
    manufacturer = EXCLUDED.manufacturer,
    year = EXCLUDED.year,
    genre = EXCLUDED.genre,
    serie = EXCLUDED.serie,
    players = EXCLUDED.players,
    nplayers = EXCLUDED.nplayers,
    emulator_name = EXCLUDED.emulator_name,
    input_controls = EXCLUDED.input_controls,
    input_buttons = EXCLUDED.input_buttons,
    buttons_colors = EXCLUDED.buttons_colors,
    history = EXCLUDED.history,
    history_copyright_long = EXCLUDED.history_copyright_long,
    youtube_video_id = EXCLUDED.youtube_video_id,
    url_image_ingame = EXCLUDED.url_image_ingame,
    url_image_title = EXCLUDED.url_image_title,
    url_image_marquee = EXCLUDED.url_image_marquee,
    url_image_cabinet = EXCLUDED.url_image_cabinet,
    url_image_flyer = EXCLUDED.url_image_flyer,
    url_icon = EXCLUDED.url_icon;

INSERT INTO public.games (
    slug, title, system, rom_filename, ipfs_cid, sha256, crc32, size_bytes,
    max_players, is_coop, cover_url, max_valid_score, score_config,
    game_name, adb_title, short_title, manufacturer, year, genre, serie,
    players, nplayers, emulator_name, input_controls, input_buttons, buttons_colors,
    history, history_copyright_long, youtube_video_id,
    url_image_ingame, url_image_title, url_image_marquee, url_image_cabinet, url_image_flyer, url_icon
) VALUES (
    'wof', 'Warriors of Fate (World 921031)', 'Arcade', 'wof.zip', 'QmPoPwZXz8j96WBRNydwGkJhzqfbHbHhKACkidcotDq453', '128288729a72f285846666146b235161d8f9101108ab2d1f62e870a143e1b57c', '9de62bfc', 3943963,
    3, true, 'https://ypsienauihfrzesknwvt.supabase.co/storage/v1/object/public/covers/wof.webp', 99999990, '{"lboard": "STA:0xH654F=16::CAN:0=1::SUB:0xH654F=0::VAL:A:b0x 7F8C*10000_M:b0x 7F8E", "verified": true, "max_valid_score": 99999990}'::jsonb,
    'wof', 'Warriors of Fate (World 921031)', 'Warriors of Fate', 'Capcom', '1992', 'Fighter / 2.5D', 'Dynasty Wars',
    3, '3P sim', 'Mame 0.289 (jul-31 2026)', 'joystick (8-way)', 2, NULL,
    'Arcade Video game published 34 years ago:

Warriors of Fate (c) 1992 Capcom Company, Limited.

World release. Game developed in Japan. For more information about the game itself, please see the original Japanese version entry; "Tenchi wo Kurau II - Sekiheki no Tatakai [B-Board 91634B-2]".

- TECHNICAL -

Runs on the "CP System" hardware.
B-Board: 91635B-2

- TRIVIA -

Warriors of Fate was released in October 1992 outside Japan and Asia. It is known in Japan as "Tenchi wo Kurau II - Sekiheki no Tatakai" and in Asia as "Sangokushi II".

There are quite a few things that were changed or taken out between the original Japanese version and Warriors of Fate. They are listed as follows:
* After the bonus stage, a scene with the 3rd emperor making comments was cut.
* After the bonus stage, there was an additional conversation with the advisor and Kuan-Ti.
* All names in-game were accompanied by their kanji.
* All names were changed and aren''t even properly translated from the originals.
* Before the bonus stage, there is a scene where Kuan-Ti is discussing with the 3rd emperor is cut.
* In stage 1, a short message from the advisor was taken out.
* In stage 1, the boss gave a short dialogue.
* In stage 3, during the opening the boss has a short dialogue.
* In stage 4, the boss had a short dialogue.
* In stage 5, Akkila-Orkhan has a short dialogue.
* In stage 5, the boss had a short dialogue.
* In stage 5, after killing the boss there is a long scene dealing with a woman and a baby that was completely cut.
* In stage 6, there were additional lines between the player and Kuan-Ti.
* In stage 8, a short message from the advisor was taken out.
* In stage 8, the boss has a short dialogue.
* In stage 9, a short message from the advisor was taken out.
* In stage 9, there was a conversation between player and the boss.
* In stage 9, you can select from 2 decisions which could determine which of 3 endings you would get.
* Some weapons were generalized in the World version.
* The demo opening and text is different giving more detail from the events that occurred in Tenchi o Kurau 1.
* The text ''Tekishou (boss name) uchiitotarii'' was accompanied with the voice at the end of every stage (The enemy commander (boss name) has been killed!).

- SERIES -

1. Dynasty Wars [B-Board 88622B-3] (1989)
2. Warriors of Fate [B-Board 91635B-2] (1992)

- CONTRIBUTE -

Edit this entry: https://www.arcade-history.com/game/3146/?o=2', 'Information provided by
Arcade History
http://www.arcade-history.com
(C) Copyright Alexis Bousiges', 'NtXgEV-4HSQ',
    'https://gateway.pinata.cloud/ipfs/QmP2FycNiDbFALqk6b754VEcJ3YR4PyvmVFGYyNAd5sP7W', 'https://gateway.pinata.cloud/ipfs/QmTeNnRa2my4eSARwZSHKhRJAk9APvyEZ4ksJ2956QrBee', 'https://gateway.pinata.cloud/ipfs/Qmdp6jvDHdDTyZi1Mt2rZWp4GN5Pno8Jw1J6xZFPhYSCiZ', NULL, 'https://gateway.pinata.cloud/ipfs/QmQeaCMsiLnCras39NNjiaPhrqb9J4uoVkooMC2vE8BcUJ', 'https://gateway.pinata.cloud/ipfs/QmXXh3xmh9qCGVBQX7sssRuaB5kZ7zfX4uJ5cKMrgmApuc'
)
ON CONFLICT (slug) DO UPDATE SET
    title = EXCLUDED.title,
    system = EXCLUDED.system,
    rom_filename = EXCLUDED.rom_filename,
    ipfs_cid = EXCLUDED.ipfs_cid,
    sha256 = EXCLUDED.sha256,
    crc32 = EXCLUDED.crc32,
    size_bytes = EXCLUDED.size_bytes,
    max_players = EXCLUDED.max_players,
    is_coop = EXCLUDED.is_coop,
    cover_url = EXCLUDED.cover_url,
    max_valid_score = EXCLUDED.max_valid_score,
    score_config = EXCLUDED.score_config,
    game_name = EXCLUDED.game_name,
    adb_title = EXCLUDED.adb_title,
    short_title = EXCLUDED.short_title,
    manufacturer = EXCLUDED.manufacturer,
    year = EXCLUDED.year,
    genre = EXCLUDED.genre,
    serie = EXCLUDED.serie,
    players = EXCLUDED.players,
    nplayers = EXCLUDED.nplayers,
    emulator_name = EXCLUDED.emulator_name,
    input_controls = EXCLUDED.input_controls,
    input_buttons = EXCLUDED.input_buttons,
    buttons_colors = EXCLUDED.buttons_colors,
    history = EXCLUDED.history,
    history_copyright_long = EXCLUDED.history_copyright_long,
    youtube_video_id = EXCLUDED.youtube_video_id,
    url_image_ingame = EXCLUDED.url_image_ingame,
    url_image_title = EXCLUDED.url_image_title,
    url_image_marquee = EXCLUDED.url_image_marquee,
    url_image_cabinet = EXCLUDED.url_image_cabinet,
    url_image_flyer = EXCLUDED.url_image_flyer,
    url_icon = EXCLUDED.url_icon;

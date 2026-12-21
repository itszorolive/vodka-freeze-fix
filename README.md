VODKA helper - by its_zorolive
insta: instagram.com/its_zorolive
yt: youtube.com/@its_zorolive

I just play games. If this helps you, follow and support me :)

What it does
- starts the VODKA launcher with the driving freeze fix (LARP_DEFER_LISTS = 0)
- switches Windows to High Performance while you play, puts it back after
- sets the launcher (and the game, if you fill in its name) to High priority

How to use
1. Put Play_VODKA.bat anywhere (Desktop is fine)
2. Double click it
3. Keep the window open while playing
4. Close the launcher normally when done, the script cleans up by itself

Dont close the script window with X while playing, your power plan
wont be restored (you can change it back in Power Options).

Needs the launcher at %LOCALAPPDATA%\VODKA\vodka-launcher.exe

Settings
Open the .bat in Notepad, only change the settings at the top (1 = on, 0 = off):
FREEZE_FIX, HIGH_POWER_PLAN, SET_PRIORITY, GAME_PROC, PERSIST

Less stutter / blurry textures
This script cant fix hardware limits:
- use 2 matching RAM sticks (dual channel), single stick is a big cause of hitching
- turn on XMP/DOCP in BIOS
- blurry textures = usually out of VRAM, drop texture quality one step
- NVIDIA control panel: power management = prefer maximum performance
- keep the game on an SSD

Antivirus / SmartScreen warning
It's a plain text .bat, open it in Notepad and read it. It doesnt
download anything or send any data.

License
(c) 2026 its_zorolive, all rights reserved.
Free for personal use and sharing as long as this README and the credits
stay in. Only edit the settings at the top. Dont repost it as yours or sell it.
No warranty, use at your own risk. Not affiliated with the VODKA devs.

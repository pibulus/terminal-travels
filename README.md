# Terminal Travels

### 15 free text adventures + a terminal launcher with soul

![Terminal Travels interactive fiction launcher with rainbow ASCII banner and SomaFM radio](screenshots/hero.png)

## Why this exists

Interactive fiction is scattered across ancient FTP servers, university archives, and random corners of the internet. Getting these games to run means wrestling with different interpreters, finding compatible versions, and navigating 40 years of file formats.

These aren't just games - they're the birth of narrative computing. Zork taught computers to understand sentences. Photopia made people cry using only text. Spider and Web invented the unreliable narrator in games.

But finding and playing them today? Pain in the ass.

So I bundled the best FREE games (no legal grey areas here), wrote a nice launcher, and made it work with one command. These games deserve to be played, not hunted down like archaeological artifacts.

---

## 🎮 What you get

```bash
• 15 hand-picked FREE games that still slap
• Terminal UI that looks good and works everywhere
• One-command install (macOS/Linux)
• Rainbow headers via lolcat
• Loading animations because waiting should be fun
• Zero config, zero Docker, zero bullshit
• 100% legal, all explicitly freeware
```

---

## 💾 Install & Run

```bash
git clone https://github.com/pibulus/terminal-travels
cd terminal-travels
./install.sh
```

The installer detects your OS, grabs dependencies (gum, figlet, lolcat, frotz, glulxe), and launches immediately. No environment variables. No config files. Just games.

After install, run anytime with:
```bash
terminal-travels
```

---

## 🌈 The Launcher Experience

When you type `terminal-travels`, you get a rainbow-gradient title, cyan selection highlights, and a clean menu of games with custom emojis. Navigate with arrow keys, hit enter to play. The launcher remembers your last played game and shows loading animations while games boot up.

```
╭─────────────────────────────────────────────╮
│          ◆ 15 GAMES LOADED ◆               │
╰─────────────────────────────────────────────╯

🎲 Select your adventure:
▶▶ 🐷 Lost Pig (2007)
   🌈 Photopia (1998)
   🕷️ Spider and Web (1998)
   🐒 Counterfeit Monkey (2012)
   [... more games ...]
```

---

## 📚 The Collection (All 100% Legal Freeware)

### MODERN MASTERPIECES
🐷 **Lost Pig** (2007) — Grunk. That's it. That's the tweet
🌈 **Photopia** (1998) — Interactive poetry about light and loss
🕷️ **Spider and Web** (1998) — Unreliable narrator inception
💜 **Violet** (2008) — Your girlfriend vs your procrastination
🌑 **Shade** (2000) — One room, infinite paranoia
🐒 **Counterfeit Monkey** (2012) — Wordplay: The Game

### CONTEMPORARY GEMS
🪄 **The Wizard Sniffer** (2017) — Fantasy comedy gold
🎨 **Coloratura** (2013) — You're the alien (finally!)
😈 **Dr Ludwig and the Devil** (2023) — Faustian bargain simulator
🔄 **Repeat the Ending** (2023) — Meta therapy session
🌃 **Slouching Towards Bedlam** (2003) — Victorian steampunk madness
♾️ **Endless, Nameless** (2019) — Sisyphean nightmare fuel

### CLASSIC GEMS
🌊 **Anchorhead** (1998) — Lovecraft horror perfection
🏰 **Dungeon** (1979) — The original MIT mainframe Zork
🚗 **Pick Up the Phone Booth and Die** (2001) — Exactly what it says

Every game hand-picked and legally free. No abandonware, no grey areas, just legitimately free interactive fiction.

---

## 🎯 How to Play

<details>
<summary><b>Basic Commands</b></summary>

**MOVING**
- `north/south/east/west` (or just `n/s/e/w`)
- `up/down` (or `u/d`)
- `enter/exit`

**INTERACTING**
- `look` (`l`) — Describe current location
- `inventory` (`i`) — Check what you're carrying
- `examine` (`x`) — Look closely at something
- `take/drop` — Pick up or put down items

**META**
- `save/restore` — Save and load progress
- `undo` — Take back last move
- `quit` — Exit to launcher
</details>

<details>
<summary><b>Pro Tips</b></summary>

- Draw maps on actual paper (trust me)
- Save before doing anything stupid
- Try everything on everything
- The parser is dumber than you think
- Read everything twice
- `x me` is always worth trying
</details>

---

## 🎮 Want More Games?

### Get the Classics Legally
- **[GOG.com](https://www.gog.com)** — Sells legal Zork Anthology and other Infocom games
- **[Steam](https://store.steampowered.com)** — Has various classic IF collections
- **[itch.io](https://itch.io/games/tag-interactive-fiction)** — Tons of modern IF, many free

### Discover More Free IF
- **[IFDB](https://ifdb.org)** — The Interactive Fiction Database
- **[IFComp](https://ifcomp.org)** — Annual competition, all entries free
- **[IFArchive](https://ifarchive.org)** — Massive collection of free games

### Add Your Own Games
Drop game files in the appropriate folder:
- Z-Machine games (.z3/.z5/.z8) → `games/z-machine/`
- Glulx games (.gblorb/.ulx) → `games/glulx/`
- TADS games (.t3) → `games/tads/`

The launcher auto-detects new games.

---

## 🔧 Technical Details

<details>
<summary><b>Project Structure</b></summary>

```
terminal-travels/
├── install.sh          # Smart installer
├── terminal-travels    # The launcher
├── games/
│   ├── z-machine/      # .z3/.z5/.z8 files
│   ├── glulx/          # .gblorb/.ulx files
│   └── tads/           # .t3 files
└── README.md           # You are here
```
</details>

<details>
<summary><b>Dependencies</b></summary>

Auto-installed by the installer:
- `gum` — Charm's TUI framework for menus
- `figlet` — ASCII art text generation
- `lolcat` — Rainbow gradient engine
- `frotz` — Z-Machine interpreter
- `glulxe` — Glulx interpreter
</details>

---

## Why These 15?

I chose games that are:
- **Legally free** — All explicitly released as freeware
- **Still amazing** — Games that hold up today
- **Parser-friendly** — No guess-the-verb nightmares
- **Respectful** — No mazes, no sudden deaths
- **Memorable** — Stories that stick with you

This collection spans 25 years of IF evolution, from Anchorhead's 1998 Lovecraft horror to Dr Ludwig's 2023 comedy gold.

---

## That's it

Simple project: free games, nice launcher, zero friction, 100% legal.

Clone it. Run it. Enjoy some interactive fiction.

If you find cool free games I missed, let me know. If something breaks, PRs welcome.

---

*"Text is the most powerful graphics engine"*
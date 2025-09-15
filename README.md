# IF Library

### 30 text adventures + a terminal launcher with soul

## Why this exists

Interactive fiction is scattered across ancient FTP servers, university archives, and random corners of the internet. Getting these games to run means wrestling with different interpreters, finding compatible versions, and navigating 40 years of file formats.

These aren't just games - they're the birth of narrative computing. Zork taught computers to understand sentences. Trinity dealt with nuclear war while Reagan was president. Photopia made people cry using only text.

But finding and playing them today? Pain in the ass.

So I bundled the best 30 games, wrote a nice launcher, and made it work with one command. These games deserve to be played, not hunted down like archaeological artifacts.

---

## 🎮 What you get

```bash
• 30 hand-picked games that still slap
• Terminal UI that looks good and works everywhere
• One-command install (macOS/Linux)
• Rainbow headers via lolcat
• Loading animations because waiting should be fun
• Zero config, zero Docker, zero bullshit
```

---

## 💾 Install & Run

```bash
git clone https://github.com/pibulus/my-if-library
cd my-if-library
./install.sh
```

The installer detects your OS, grabs dependencies (gum, figlet, lolcat, frotz, glulxe), and launches immediately. No environment variables. No config files. Just games.

After install, run anytime with:
```bash
if-library
```

---

## 🌈 The Launcher Experience

When you type `if-library`, you get a rainbow-gradient title, cyan selection highlights, and a clean menu of 30 games with custom emojis. Navigate with arrow keys, hit enter to play. The launcher remembers your last played game and shows loading animations while games boot up.

```
╭─────────────────────────────────────────────╮
│          ◆ 30 GAMES LOADED ◆               │
╰─────────────────────────────────────────────╯

🎲 Select your adventure:
▶▶ 👑 Zork I: The Great Underground Empire (1980)
   🧙 Zork II: The Wizard of Frobozz (1981)
   ⚔️ Zork III: The Dungeon Master (1982)
   🚀 Hitchhiker's Guide to the Galaxy (1984)
   [... more games ...]
```

---

## 📚 The Collection

### INFOCOM CLASSICS
👑 **Zork I-III** — The legendary underground empire
🚀 **Hitchhiker's Guide** — Douglas Adams' sci-fi masterpiece
🤖 **Planetfall** — Your best friend is a robot
☢️ **Trinity** — Cold War time travel mindfuck
🌟 **Wishbringer** — Infocom's "easy" game (it's not)
🏰 **Dungeon** — The original mainframe Zork

### MODERN CLASSICS
🌊 **Anchorhead** — Lovecraft horror perfection
🌈 **Photopia** — Interactive poetry about light
🐷 **Lost Pig** — Grunk. That's it. That's the tweet
🕷️ **Spider and Web** — Unreliable narrator inception
💜 **Violet** — Your girlfriend vs your procrastination
🌑 **Shade** — One room, infinite paranoia

### CONTEMPORARY GEMS
🪄 **The Wizard Sniffer** — Fantasy comedy gold
👻 **What Heart Heard** — Emily Short brilliance
😈 **Dr Ludwig & the Devil** — Faustian bargain simulator
🎨 **Coloratura** — You're the alien (finally!)
🔄 **Repeat the Ending** — Meta therapy session
🌃 **Slouching Towards Bedlam** — Victorian steampunk madness
🐒 **Counterfeit Monkey** — Wordplay: The Game
♾️ **Endless, Nameless** — Sisyphean nightmare fuel

Every game hand-picked. No filler. No "historically important but boring" games. Just the good shit.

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

## 🔧 Technical Details

<details>
<summary><b>Project Structure</b></summary>

```
my-if-library/
├── install.sh       # Smart installer
├── if-library       # The launcher
├── games/
│   ├── z-machine/   # .z3/.z5/.z8 files (Infocom era)
│   ├── glulx/       # .gblorb/.ulx files (modern IF)
│   └── tads/        # .t3 files (TADS games)
└── README.md        # You are here
```
</details>

<details>
<summary><b>Dependencies</b></summary>

Auto-installed by the installer:
- `gum` — Charm's TUI framework for menus
- `figlet` — ASCII art text generation
- `lolcat` — Rainbow gradient engine
- `frotz` — Z-Machine interpreter (Infocom games)
- `glulxe` — Glulx interpreter (modern IF)
</details>

<details>
<summary><b>Adding Your Own Games</b></summary>

Drop game files in the appropriate folder:
- Z-Machine games (.z3/.z5/.z8) → `games/z-machine/`
- Glulx games (.gblorb/.ulx) → `games/glulx/`
- TADS games (.t3) → `games/tads/`

The launcher auto-detects new games. Known games get custom emojis and descriptions, unknown games get generic ones.
</details>

---

## Why These 30?

I went through hundreds of IF games to find these. They're here because they:

- Still feel fresh today
- Have parsers that actually work
- Tell stories that stick with you
- Respect your time (no mazes, no sudden deaths)
- Make you want to tell someone about them

Some are famous, some are hidden gems, all are worth your evening.

---

## That's it

Simple project: good games, nice launcher, zero friction.

Clone it. Run it. Enjoy some interactive fiction.

If you find cool games I missed, let me know. If something breaks, PRs welcome.

---

*"Text is the most powerful graphics engine"*
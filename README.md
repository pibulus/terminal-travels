```
╔═══════════════════════════════════════════════════════════════════╗
║                                                                   ║
║   ▄█▀ ▀█▀    █   ▀ █▄▄ █▀▄ ▄▀▄ █▀▄ ▀▄▀                         ║
║    █  █▀     █   █ █▄█ █▀▄ █▀█ █▀▄  █                          ║
║   ▄█▄ ▄█     █▄▄ ▄ █▄█ █ █ █ █ █ █  █                          ║
║                                                                   ║
║         30 classic text games + a launcher that doesn't suck     ║
║                                                                   ║
╚═══════════════════════════════════════════════════════════════════╝
```

## What is this?

Interactive fiction. Text adventures. Whatever you call them, these are games where you type commands and read stories. No graphics, just your imagination and a parser that sometimes understands what you mean.

This is my collection of 30 games that are actually worth playing, wrapped in a terminal launcher with colors and animations because why not.

## Just make it work

```bash
git clone https://github.com/yourusername/my-if-library
cd my-if-library
./install.sh
```

The installer figures out if you're on macOS or Linux, installs what's missing (gum, figlet, lolcat, frotz, glulxe), and launches the library. That's it.

## The games

```
▓▓▓ CLASSIC INFOCOM ▓▓▓
👑 Zork I-III          - The underground empire trilogy
🚀 Hitchhiker's Guide  - Douglas Adams being Douglas Adams
🤖 Planetfall         - Best robot buddy in gaming
☢️ Trinity            - Time travel Cold War nightmare

▒▒▒ MODERN CLASSICS ▒▒▒
🌊 Anchorhead         - Lovecraft without the racism
🌈 Photopia           - Will make you cry about colors
🐷 Lost Pig           - Grunk is best protagonist
🕷️ Spider and Web     - Unreliable narrator perfection

░░░ WEIRD & WONDERFUL ░░░
🪄 The Wizard Sniffer - Yes that's the real title
👻 What Heart Heard   - Emily Short doing Emily Short things
😈 Dr Ludwig          - Deal with the devil gone wrong
🎨 Coloratura         - You're the alien
```

## Playing the games

Basic commands every game understands:
```
look (l)      - See where you are
inventory (i) - Check your stuff
examine (x)   - Look at things
north (n)     - Go places
save          - Save your game
restore       - Load your game
```

Pro tip: Draw maps on paper. Trust me.

## What gets installed

- **gum** - Makes the menus pretty
- **figlet** - ASCII art headers
- **lolcat** - Rainbow colors because why not
- **frotz** - Plays old Infocom games
- **glulxe** - Plays newer games

All handled automatically by the installer.

## The launcher

Just run `if-library` after installing. You get:
- Cyan gradient dividers ░▒▓█▓▒░
- "ADVENTURE TIME" in rainbow figlet
- Emoji icons for each game
- Loading animations when launching
- Pretty selection UI

It's terminal eye candy that actually works.

## Structure

```
my-if-library/
├── install.sh    # Run this first
├── if-library    # The launcher
├── games/        # 30 game files
│   ├── z-machine/   # Infocom era
│   ├── glulx/       # Modern era
│   └── tads/        # TADS games
└── README.md     # You're reading it
```

## Adding games

Drop new game files in the right folder:
- `.z3/.z5/.z8` → `games/z-machine/`
- `.gblorb/.ulx` → `games/glulx/`
- `.t3` → `games/tads/`

They show up automatically.

## That's it

Clone it, run the installer, play games. No configuration, no bullshit.

If something breaks, the installer tells you what's wrong. If you hate the colors, edit the script. If you want different games, add them.

---

*"The best interactive fiction feels like magic but works like clockwork"*
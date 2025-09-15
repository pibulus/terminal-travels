# 📚 Interactive Fiction Library

Welcome to your personal Interactive Fiction collection! This library contains classic text adventures and modern parser-based games.

## 🎮 Quick Start

### Launch from sys2 menu:
```bash
sys2
# Navigate to: Terminal Games & MMOs → Text Adventures - Interactive Fiction
# Select: 🎮 Launch IF Manager (All Games)
```

### Direct launch:
```bash
# Launch the IF Manager
~/.claude/scripts/if-manager.sh

# Or play a specific game directly
frotz ~/.claude/if-games/z-machine/zork1.z5
glulxe ~/.claude/if-games/glulx/THE\ BAT.gblorb
```

## 📖 Available Games

### Classic Infocom (Z-Machine)
- **Zork I-III**: The legendary underground empire trilogy
- **Hitchhiker's Guide**: Douglas Adams' sci-fi comedy
- **Planetfall**: Steve Meretzky's robot buddy adventure  
- **Wishbringer**: Beginner-friendly fantasy quest

### Modern Classics (Z-Machine)
- **Photopia**: Award-winning emotional narrative
- **Anchorhead**: Lovecraftian horror masterpiece (1998)

### Contemporary IF (Glulx)
- **The Bat**: Gothic mystery
- **Dr Horror's House of Terror**: Comedy horror
- **Dr Ludwig and the Devil**: Deal with the devil tale
- **And Then You Come to a House**: Atmospheric mystery
- **What Heart Heard of Ghost Guessed**: Emily Short work

### TADS Games
- **According to Cain**: Jim Nelson's biblical noir

## 🕹️ Basic Commands

```
look / l          - Examine your surroundings
inventory / i     - Check what you're carrying  
examine / x       - Look closely at something
take / get        - Pick up an object
drop              - Put down an object

north/south/east/west (n/s/e/w) - Movement
up/down (u/d)                    - Vertical movement

save              - Save your game
restore           - Load a saved game
quit              - Exit the game
```

## 🔧 Interpreters

- **Frotz**: Handles Z-Machine games (.z3, .z5, .z8)
- **Glulxe**: Handles Glulx games (.gblorb, .ulx)
- **TADS**: Not installed (requires manual setup)

## 📁 Directory Structure

```
~/.claude/if-games/
├── z-machine/     # Classic Infocom & Z-code games
├── glulx/         # Modern Glulx format games
├── tads/          # TADS games (need interpreter)
├── saves/         # Your saved games
└── README.md      # This file
```

## 🌐 Get More Games

- [IFDB](https://ifdb.org) - Interactive Fiction Database
- [IF Archive](https://ifarchive.org) - Massive collection
- [IFDB Top 100](https://ifdb.org/viewlist?id=k7rrytlz3wihmwvo) - Best rated games

### Recommended Downloads
- **Spider and Web** - Genius spy thriller with unreliable narrator
- **Lost Pig** - Hilarious orc adventure
- **Counterfeit Monkey** - Wordplay masterpiece
- **Hadean Lands** - Alchemical puzzle epic

## 💡 Tips

1. **Draw maps**: Graph paper helps navigate complex worlds
2. **Save often**: Before risky actions
3. **Examine everything**: Hidden details everywhere
4. **Try variations**: "push button" vs "press button"
5. **Think like the author**: What would they expect?

## 🎭 Parser Responses

- "You can't see that here" - Object doesn't exist or wrong name
- "You can't go that way" - No exit in that direction
- "I don't understand" - Syntax error, try rephrasing
- "You can't do that" - Action not implemented for that object

Happy adventuring! 🗝️
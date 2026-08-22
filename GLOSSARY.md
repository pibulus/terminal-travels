# GLOSSARY.md

## Main Script
**terminal-travels** - Bash game launcher for Interactive Fiction games

## Key Functions
**start_music()** - Launches mpv with SomaFM stream in background
**stop_music()** - Kills mpv process, stops playback
**toggle_music()** - Switches music on/off
**change_station(station, url)** - Switches to different SomaFM stream
**show_main_menu()** - Main launcher interface with game list
**show_settings()** - Music station selector
**launch_game(path)** - Starts selected IF game with appropriate interpreter
**cleanup()** - Trap function, kills music on exit

## Music Stations
**Groove Salad** - Downtempo ambient electronic
**Drone Zone** - Atmospheric ambient soundscapes
**Secret Agent** - Spy/lounge music
**Underground 80s** - Classic 80s underground
**Deep Space One** - Deep ambient space music
**Indie Pop Rocks** - Independent pop/rock
**Lush** - Sensuous vocals and instrumentals
**Beat Blender** - Electronic beat mix

## Dependencies
**gum** - TUI components for menus and styling
**mpv** - Music player for streaming
**frotz/glulxe/gargoyle** - IF game interpreters

## Directory Structure
**$SCRIPT_DIR** - Auto-detected script location
**IF_DIR** - Game directory (defaults to ./games)

## Color Scheme
**PURPLE (213)** - Main accent
**CYAN (51)** - Secondary
**YELLOW (220)** - Highlights
**RED (196)** - Errors
**GREY (245)** - Subdued text
**GREEN (120)** - Success messages
**PINK (205)** - Retro accent
**BLUE (33)** - Info text

## Concepts
**Interactive Fiction** - Text-based adventure games
**SomaFM integration** - Commercial-free internet radio streams
**Background music** - mpv runs in separate process
**Auto-interpreter detection** - Chooses frotz/glulxe based on game format
**Minimal state** - No save files or stats tracking
**Retro aesthetics** - Terminal-based UI with color themes

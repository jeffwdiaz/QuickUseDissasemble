# QuickUse Disassemble (QUDisassemble) - Technical Specification

## Overview

Project Zomboid mod that adds keybinds for pick up, place, disassemble, and rotate operations using the built-in moveable cursor system.

## Requirements

- Keybind for pick up (using moveable cursor system)
- Keybind for place (using "place" mode)
- Keybind for disassemble (using "scrap" mode)
- Keybind for rotate (using moveable cursor system)
- Configurable keybind assignments via mod options

## Technical Details

- Language: Lua
- Target: Project Zomboid Build 42
- Structure: Standard mod folder layout
- Distribution: Workshop compatible

## Implementation Architecture

- **Cursor Mode System**: Uses ISMoveableCursor.changeModeKey() and setMoveableMode()
- **Confirmed Modes**: "place" and "scrap" modes verified working
- **Action Classes**: ISMoveableCursor, ISMoveablesAction, ISGrabItemAction
- **Event System**: Events.OnKeyPressed for keybind handling
- **Mod Options**: PZAPI.ModOptions for configurable keybinds

## Success Criteria

- Performance: No noticeable frame impact during keypress handling
- Quality: Stable gameplay with no errors in console
- Testing: In-game verification of all keybinds, cursor mode changes, and action execution
- User Experience: Smooth transitions between action modes with clear visual feedback

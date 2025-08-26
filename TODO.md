# QuickUse Disassemble (QUDisassemble) - Development To-Do List

## Phase 1: Research and Planning ✅ COMPLETED

- [x] Research Project Zomboid keybind implementation patterns
- [x] Investigate moveable cursor system and action modes
- [x] Document confirmed mode strings ("place", "scrap")
- [x] Research action implementation classes (ISMoveableCursor, ISMoveablesAction, ISGrabItemAction)
- [x] Create comprehensive API reference documentation
- [x] Determine implementation approach (cursor mode vs direct action)

## Phase 2: Core Implementation

- [ ] Implement mod options system with four configurable keybinds
- [ ] Create keybind event handlers for each action
- [ ] Implement place action using "place" mode
- [ ] Implement disassemble action using "scrap" mode
- [ ] Research and implement pick up action mode
- [ ] Research and implement rotate action mode

## Phase 3: Testing and Refinement

- [ ] Test all keybinds in-game
- [ ] Verify cursor mode transitions work correctly
- [ ] Test action execution after target selection
- [ ] Validate multiplayer compatibility
- [ ] Performance testing and optimization

## Technical Infrastructure

- [ ] Set up proper file structure for Build 42 compatibility
- [ ] Implement error handling and validation
- [ ] Add debug logging and console output
- [ ] Create mod info and metadata files

## Testing & Quality Assurance

- [ ] In-game testing of all four keybinds
- [ ] Console error checking and debugging
- [ ] User experience testing and feedback
- [ ] Compatibility testing with other mods

## Notes

- Research phase completed successfully - all major APIs and patterns identified
- Confirmed working modes: "place" and "scrap"
- Need to verify exact mode strings for pick up and rotate actions
- Cursor mode approach confirmed as the recommended implementation method
- Project Zomboid has built-in systems for all required functionality

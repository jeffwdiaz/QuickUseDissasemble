# Project Map

## Directory Structure

. (project root)
| .gitignore
| .gitmodules
| CHANGELOG.md
| PROJECT_MAP.md
| README.md
| SPEC.md
| TODO.md
|
+---QuickUseDissasemble
| | preview.png
| | workshop.txt
| |
| \---contents
| \---mods
| \---QuickUseDissasemble
| | icon.png
| | mod.info
| | poster.png
| |
| +---42
| | | icon.png
| | | mod.info
| | | poster.png
| | |
| | \---media
| | \---lua
| | +---client
| | | QUDrugs.lua
| | | QUDrugsOptions.lua
| | |
| | \---shared
| | \---Translate
| | \---EN
| \---common
| .gitkeep

## Descriptions

- QuickUseDissasemble: Mod packaging root containing preview and workshop metadata.
- QuickUseDissasemble/contents/mods/QuickUseDissasemble: Primary mod directory for distribution.
- QuickUseDissasemble/42: Version-specific assets and config for supported PZ builds.
- 42/media/lua/client: Client-side Lua scripts for keybind functionality.
- 42/media/lua/shared/Translate/EN: English translations.
- QuickUseDissasemble/common: Shared assets placeholder.

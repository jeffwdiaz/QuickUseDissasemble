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
+---docs
| deploy_mod.bat
| QUD_API_Ref.md
| QUScrap_API_Ref.md
| upload_to_workshop.ps1
|
+---QuickUseDisassemble
| | preview.png
| | workshop.txt
| |
| \---contents
| \---mods
| \---QuickUseDisassemble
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

- **docs/**: Project documentation and deployment scripts
  - **QUD_API_Ref.md**: Legacy API reference from original drug mod
  - **QUScrap_API_Ref.md**: Comprehensive API reference for disassembly mod implementation
  - **deploy_mod.bat**: Windows batch script for mod deployment
  - **upload_to_workshop.ps1**: PowerShell script for Steam Workshop uploads
- **QuickUseDisassemble/**: Mod packaging root containing preview and workshop metadata
- **QuickUseDisassemble/contents/mods/QuickUseDisassemble/**: Primary mod directory for distribution
- **QuickUseDisassemble/42/**: Version-specific assets and config for Project Zomboid Build 42
- **42/media/lua/client/**: Client-side Lua scripts for keybind functionality (currently contains old drug mod files)
- **42/media/lua/shared/Translate/EN/**: English translation files
- **QuickUseDisassemble/common/**: Shared assets placeholder

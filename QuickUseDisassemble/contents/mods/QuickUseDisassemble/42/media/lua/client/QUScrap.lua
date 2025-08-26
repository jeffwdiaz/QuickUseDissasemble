-- QuickUse Disassemble Mod - Disassemble/Scrap functionality only
-- Project Zomboid Build 42 compatible
-- Author: fireblanket
--
-- Testing ONLY the disassemble/scrap cursor mode functionality

-- Required modules
require "QUScrapOptions"

-- Function to handle disassemble keybind - uses "scrap" cursor mode
local function onDisassembleKeybindPressed()
    local player = getPlayer()
    if not player then 
        print("QUScrap: Error - No player found!")
        return 
    end
    
    print("QUScrap: Disassemble keybind pressed")
    
    -- Create moveable cursor and set to scrap mode
    local mo = ISMoveableCursor:new(player)
    if not mo then
        print("QUScrap: Error - Failed to create moveable cursor")
        return
    end
    
    -- Set the cursor mode to scrap (disassemble)
    mo:setMoveableMode("scrap")
    
    -- Activate the cursor for the player
    getCell():setDrag(mo, mo.player)
    
    print("QUScrap: Entered disassemble mode")
    player:Say("Entering disassemble mode.")
end

-- Main keybind handler function - ONLY for disassemble
local function handleKeybind(keyCode)
    local disassembleKey = QUScrapSettings.getDisassembleKeybind()
    
    -- Check if disassemble keybind was pressed
    if keyCode == disassembleKey and disassembleKey > 0 then
        onDisassembleKeybindPressed()
    end
end

-- Set up keybindings when mod loads
Events.OnGameStart.Add(function()
    print("QUScrap: Mod loading, setting up disassemble keybind...")
    
    local disassembleKey = QUScrapSettings.getDisassembleKeybind()
    
    if disassembleKey > 0 then
        print("QUScrap: Disassemble keybind set to key code: " .. disassembleKey)
    else
        print("QUScrap: Disassemble keybind not set - configure in mod options")
    end
    
    print("QUScrap: Disassemble keybind setup complete")
end)

-- Handle key presses
Events.OnKeyPressed.Add(function(key)
    handleKeybind(key)
end)

print("QUScrap: Disassemble-only mod loaded successfully")

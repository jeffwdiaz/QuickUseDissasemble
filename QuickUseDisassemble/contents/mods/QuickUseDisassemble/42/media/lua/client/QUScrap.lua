-- QuickUse Disassemble Mod - Disassemble and Pick Up functionality
-- Project Zomboid Build 42 compatible
-- Author: fireblanket
--
-- Implements disassemble/scrap and pick up cursor mode functionality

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

-- Function to handle pick up keybind - uses "grab" cursor mode
local function onPickUpKeybindPressed()
    local player = getPlayer()
    if not player then 
        print("QUScrap: Error - No player found!")
        return 
    end
    
    print("QUScrap: Pick up keybind pressed")
    
    -- Create moveable cursor and set to grab mode
    local mo = ISMoveableCursor:new(player)
    if not mo then
        print("QUScrap: Error - Failed to create moveable cursor")
        return
    end
    
    -- Set the cursor mode to grab (pick up)
    mo:setMoveableMode("grab")
    
    -- Activate the cursor for the player
    getCell():setDrag(mo, mo.player)
    
    print("QUScrap: Entered pick up mode")
    player:Say("Entering pick up mode.")
end

-- Main keybind handler function for disassemble and pick up
local function handleKeybind(keyCode)
    local disassembleKey = QUScrapSettings.getDisassembleKeybind()
    local pickUpKey = QUScrapSettings.getPickUpKeybind()
    
    -- Check if disassemble keybind was pressed
    if keyCode == disassembleKey and disassembleKey > 0 then
        onDisassembleKeybindPressed()
    end
    
    -- Check if pick up keybind was pressed
    if keyCode == pickUpKey and pickUpKey > 0 then
        onPickUpKeybindPressed()
    end
end

-- Set up keybindings when mod loads
Events.OnGameStart.Add(function()
    print("QUScrap: Mod loading, setting up keybinds...")
    
    local disassembleKey = QUScrapSettings.getDisassembleKeybind()
    local pickUpKey = QUScrapSettings.getPickUpKeybind()
    
    if disassembleKey > 0 then
        print("QUScrap: Disassemble keybind set to key code: " .. disassembleKey)
    else
        print("QUScrap: Disassemble keybind not set - configure in mod options")
    end
    
    if pickUpKey > 0 then
        print("QUScrap: Pick up keybind set to key code: " .. pickUpKey)
    else
        print("QUScrap: Pick up keybind not set - configure in mod options")
    end
    
    print("QUScrap: Keybind setup complete")
end)

-- Handle key presses
Events.OnKeyPressed.Add(function(key)
    handleKeybind(key)
end)

print("QUScrap: Disassemble and Pick Up mod loaded successfully")

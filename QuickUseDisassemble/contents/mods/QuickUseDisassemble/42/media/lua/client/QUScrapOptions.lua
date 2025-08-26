-- QuickUse Disassemble Mod - Mod Options Configuration
-- Project Zomboid Build 42 compatible
-- Author: fireblanket
--
-- Provides configurable keybind for disassemble/scrap functionality only

require "PZAPI/ModOptions"

-- Mod Options Setup
local QUScrapOptions = PZAPI.ModOptions:create("QuickUseDisassemble", "QuickUse Disassemble")

-- Add title and description
QUScrapOptions:addDescription(
    "- [ Configure QuickUse Disassemble keybinding ] -")

-- * ---------------------------------------------------------------------------
-- * Key binding option

QUScrapOptions:addDescription("- [ Key Binding ] -")

QUScrapOptions:addDescription("Configure your preferred key for disassemble action:")

-- Disassemble keybind
QUScrapOptions:addKeyBind(
    "disassembleKeybind",
    "Disassemble",
    0, -- Default: none (unbound)
    "Key binding to enter disassemble mode for objects"
)

-- * ---------------------------------------------------------------------------
-- * Information section

QUScrapOptions:addDescription("- [ Information ] -")

QUScrapOptions:addDescription("Action Details:")
QUScrapOptions:addDescription("• Disassemble: Enters disassemble mode for scrapping objects")

QUScrapOptions:addDescription("")
QUScrapOptions:addDescription("Note: Set key to 0 to disable the action")
QUScrapOptions:addDescription("Keybind is configurable and can be changed at any time")

-- Global access to options
QUScrapModOptions = QUScrapOptions

-- Helper functions to check option values
QUScrapSettings = {}

-- Function to get disassemble keybind
function QUScrapSettings.getDisassembleKeybind()
    return QUScrapModOptions:getOption("disassembleKeybind"):getValue()
end

-- Function to check if disassemble keybind is configured
function QUScrapSettings.hasDisassembleKeybind()
    return QUScrapSettings.getDisassembleKeybind() > 0
end

-- Function to validate keybind configuration
function QUScrapSettings.validateKeybind()
    local disassembleKey = QUScrapSettings.getDisassembleKeybind()
    
    if disassembleKey == 0 then
        return "No disassemble keybind configured - mod will not function"
    end
    
    return nil -- No issues
end

print("QUScrap: Mod options loaded successfully")
print("QUScrap: Available settings functions:")
print("  - QUScrapSettings.getDisassembleKeybind()")
print("  - QUScrapSettings.hasDisassembleKeybind()")
print("  - QUScrapSettings.validateKeybind()")

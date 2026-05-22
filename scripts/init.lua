
local variant = Tracker.ActiveVariantUID

-- Items
require("scripts/items_import")
Tracker:AddItems("items/brushes.json")
Tracker:AddItems("items/divine_instruments.json")

-- Logic
require("scripts/logic/logic_helper")
require("scripts/logic/base_logic")
require("scripts/logic/graph_logic/logic_main")

-- Maps
if Tracker.ActiveVariantUID == "maps-u" then
    Tracker:AddMaps("maps/maps-u.json")  
else
    Tracker:AddMaps("maps/maps.json")  
end  

if PopVersion and PopVersion >= "0.23.0" then
    Tracker:AddLocations("locations/dungeons.json")
    Tracker:AddLocations("locations/Kamiki_Village.json")
    Tracker:AddLocations("locations/Shinshu_Field.json")
    Tracker:AddLocations("locations/River_of_the_Heavens.json")
     Tracker:AddLocations("locations/Cave_of_Nagi.json")
     Tracker:AddLocations("locations/Agata_Forest.json")
end

-- Layout
require("scripts/layouts_import")

-- Locations
require("scripts/locations_import")


-- AutoTracking for Poptracker
if PopVersion and PopVersion >= "0.26.0" then
    require("scripts/autotracking")
end

function OnFrameHandler()
    ScriptHost:RemoveOnFrameHandler("load handler")
    -- stuff
    ScriptHost:AddWatchForCode("StateChanged", "*", StateChanged)
    ScriptHost:AddOnLocationSectionChangedHandler("location_section_change_handler", LocationHandler)
    CreateLuaManualStorageItem("manual_location_storage")
    ForceUpdate()
end
require("scripts/luaitems")
require("scripts/watches")
ScriptHost:AddOnFrameHandler("load handler", OnFrameHandler)

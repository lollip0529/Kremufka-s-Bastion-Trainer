data remove storage kbt:loadouts runtime.items
data modify storage kbt:loadouts runtime.items set from storage kbt:editor_loadout preset.items
execute if data storage kbt:loadouts runtime.items[{tag:{kbtRouteWand:1b,kbtRouteTool:9}}] run function kbt:loadout/editor/settings_tool/normalize
function kbt:loadout/restore
data remove storage kbt:loadouts runtime.items

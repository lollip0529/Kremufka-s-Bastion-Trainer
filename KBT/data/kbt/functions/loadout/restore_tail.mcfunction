data modify storage kbt:loadouts runtime.queue[{Slot:27b}].Slot set value 0b
data modify storage kbt:loadouts runtime.queue[{Slot:28b}].Slot set value 1b
data modify storage kbt:loadouts runtime.queue[{Slot:29b}].Slot set value 2b
data modify storage kbt:loadouts runtime.queue[{Slot:30b}].Slot set value 3b
data modify storage kbt:loadouts runtime.queue[{Slot:31b}].Slot set value 4b
data modify storage kbt:loadouts runtime.queue[{Slot:32b}].Slot set value 5b
data modify storage kbt:loadouts runtime.queue[{Slot:33b}].Slot set value 6b
data modify storage kbt:loadouts runtime.queue[{Slot:34b}].Slot set value 7b
data modify storage kbt:loadouts runtime.queue[{Slot:35b}].Slot set value 8b
data modify block 1004 255 -1007 Items set from storage kbt:loadouts runtime.queue
loot replace entity @s inventory.18 9 mine 1004 255 -1007 minecraft:stick{kbt_loadout_tool:1b}

data modify storage kbt:loadouts runtime.queue[{Slot:-106b}].Slot set value 0b
data modify storage kbt:loadouts runtime.queue[{Slot:100b}].Slot set value 1b
data modify storage kbt:loadouts runtime.queue[{Slot:101b}].Slot set value 2b
data modify storage kbt:loadouts runtime.queue[{Slot:102b}].Slot set value 3b
data modify storage kbt:loadouts runtime.queue[{Slot:103b}].Slot set value 4b
data modify block 1004 255 -1007 Items set from storage kbt:loadouts runtime.queue
loot replace entity @s weapon.offhand 5 mine 1004 255 -1007 minecraft:stick{kbt_loadout_tool:1b}

# A shulker has the same slot numbers as the hotbar and first two inventory rows.
data modify block 1004 255 -1007 Items set from storage kbt:loadouts runtime.queue
loot replace entity @s hotbar.0 27 mine 1004 255 -1007 minecraft:stick{kbt_loadout_tool:1b}
data modify storage kbt:loadouts runtime.queue set value []
data modify storage kbt:loadouts runtime.queue append from storage kbt:loadouts runtime.items[{Slot:27b}]
data modify storage kbt:loadouts runtime.queue append from storage kbt:loadouts runtime.items[{Slot:28b}]
data modify storage kbt:loadouts runtime.queue append from storage kbt:loadouts runtime.items[{Slot:29b}]
data modify storage kbt:loadouts runtime.queue append from storage kbt:loadouts runtime.items[{Slot:30b}]
data modify storage kbt:loadouts runtime.queue append from storage kbt:loadouts runtime.items[{Slot:31b}]
data modify storage kbt:loadouts runtime.queue append from storage kbt:loadouts runtime.items[{Slot:32b}]
data modify storage kbt:loadouts runtime.queue append from storage kbt:loadouts runtime.items[{Slot:33b}]
data modify storage kbt:loadouts runtime.queue append from storage kbt:loadouts runtime.items[{Slot:34b}]
data modify storage kbt:loadouts runtime.queue append from storage kbt:loadouts runtime.items[{Slot:35b}]
execute if data storage kbt:loadouts runtime.queue[0] run function kbt:loadout/restore_tail
data modify storage kbt:loadouts runtime.queue set value []
data modify storage kbt:loadouts runtime.queue append from storage kbt:loadouts runtime.items[{Slot:-106b}]
data modify storage kbt:loadouts runtime.queue append from storage kbt:loadouts runtime.items[{Slot:100b}]
data modify storage kbt:loadouts runtime.queue append from storage kbt:loadouts runtime.items[{Slot:101b}]
data modify storage kbt:loadouts runtime.queue append from storage kbt:loadouts runtime.items[{Slot:102b}]
data modify storage kbt:loadouts runtime.queue append from storage kbt:loadouts runtime.items[{Slot:103b}]
execute if data storage kbt:loadouts runtime.queue[0] run function kbt:loadout/restore_equipment
data remove storage kbt:loadouts runtime.queue
# Nonstandard stacks can split in the loot command. Use the original per-slot transfer in that case.
data modify storage kbt:loadouts runtime.transfer set from storage kbt:loadouts runtime.items
execute store success score #lo_diff kbt.settings run data modify storage kbt:loadouts runtime.transfer set from entity @s Inventory
execute if score #lo_diff kbt.settings matches 1 run clear @s
execute if score #lo_diff kbt.settings matches 1 run data modify storage kbt:loadouts runtime.queue set from storage kbt:loadouts runtime.items

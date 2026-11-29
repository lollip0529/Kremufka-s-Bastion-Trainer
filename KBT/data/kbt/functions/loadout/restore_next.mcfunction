execute store result score #lo_slot kbt.settings run data get storage kbt:loadouts runtime.queue[0].Slot
data modify storage kbt:loadouts runtime.transfer set from storage kbt:loadouts runtime.queue[0]
data remove storage kbt:loadouts runtime.queue[0]
data modify storage kbt:loadouts runtime.transfer.Slot set value 0b
data modify block 1004 255 -1007 Items set value []
data modify block 1004 255 -1007 Items append from storage kbt:loadouts runtime.transfer
execute if score #lo_slot kbt.settings matches 0..8 run function kbt:loadout/restore_hotbar
execute if score #lo_slot kbt.settings matches 9..22 run function kbt:loadout/restore_inv_a
execute if score #lo_slot kbt.settings matches 23..35 run function kbt:loadout/restore_inv_b
execute if score #lo_slot kbt.settings matches 100..103 run function kbt:loadout/restore_armor
execute if score #lo_slot kbt.settings matches -106 run loot replace entity @s weapon.offhand 1 mine 1004 255 -1007 minecraft:stick{kbt_loadout_tool:1b}
execute if data storage kbt:loadouts runtime.queue[0] run function kbt:loadout/restore_next

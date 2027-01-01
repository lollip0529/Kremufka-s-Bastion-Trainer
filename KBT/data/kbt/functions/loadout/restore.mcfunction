data modify storage kbt:loadouts backup.items set from entity @s Inventory
# An immediate restart already cleared the player in practice/reset_player.
execute unless score #gp_stay kbt.settings matches 1 run clear @s
execute if score #gp_stay kbt.settings matches 1 if data storage kbt:loadouts backup.items[0] run clear @s
data remove storage kbt:loadouts runtime.queue
execute if data storage kbt:loadouts runtime.items[0] run data modify storage kbt:loadouts runtime.queue set from storage kbt:loadouts runtime.items
execute if data storage kbt:loadouts runtime.queue[0] run setblock 1004 255 -1007 minecraft:yellow_shulker_box
execute store result score #lo_slot kbt.settings run data get storage kbt:loadouts runtime.queue[3].Slot
execute if data storage kbt:loadouts runtime.queue[3] if score #lo_slot kbt.settings matches 0..26 run function kbt:loadout/restore_batch
execute if data storage kbt:loadouts runtime.queue[0] run function kbt:loadout/restore_next
execute if block 1004 255 -1007 minecraft:yellow_shulker_box run data modify block 1004 255 -1007 Items set value []
execute if block 1004 255 -1007 minecraft:yellow_shulker_box run setblock 1004 255 -1007 minecraft:air
data remove storage kbt:loadouts runtime.transfer
data remove storage kbt:loadouts runtime.queue
function kbt:practice/clear_drops

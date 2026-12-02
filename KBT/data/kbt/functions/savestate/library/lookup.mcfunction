data remove storage kbt:savestate_library record
execute if score #ss_slot kbt.settings matches 1 run data modify storage kbt:savestate_library record set from storage kbt:savestate_library records[0]
execute if score #ss_slot kbt.settings matches 2 run data modify storage kbt:savestate_library record set from storage kbt:savestate_library records[1]
execute if score #ss_slot kbt.settings matches 3 run data modify storage kbt:savestate_library record set from storage kbt:savestate_library records[2]
execute if score #ss_slot kbt.settings matches 4 run data modify storage kbt:savestate_library record set from storage kbt:savestate_library records[3]
execute if score #ss_slot kbt.settings matches 5 run data modify storage kbt:savestate_library record set from storage kbt:savestate_library records[4]
execute if score #ss_slot kbt.settings matches 6 run data modify storage kbt:savestate_library record set from storage kbt:savestate_library records[5]
execute if score #ss_slot kbt.settings matches 7 run data modify storage kbt:savestate_library record set from storage kbt:savestate_library records[6]
execute if score #ss_slot kbt.settings matches 8 run data modify storage kbt:savestate_library record set from storage kbt:savestate_library records[7]
execute if score #ss_slot kbt.settings matches 9 run data modify storage kbt:savestate_library record set from storage kbt:savestate_library records[8]
execute if score #ss_slot kbt.settings matches 10 run data modify storage kbt:savestate_library record set from storage kbt:savestate_library records[9]
execute if score #ss_slot kbt.settings matches 11 run data modify storage kbt:savestate_library record set from storage kbt:savestate_library records[10]
execute if score #ss_slot kbt.settings matches 12 run data modify storage kbt:savestate_library record set from storage kbt:savestate_library records[11]
scoreboard players set #ss_owner_diff kbt.settings 1
execute if data storage kbt:savestate_library record.owner run data modify storage kbt:savestate_library owner set from storage kbt:savestate_library record.owner
execute if data storage kbt:savestate_library record.owner store success score #ss_owner_diff kbt.settings run data modify storage kbt:savestate_library owner set from entity @s UUID
execute if score #ss_owner_diff kbt.settings matches 1 run data remove storage kbt:savestate_library record

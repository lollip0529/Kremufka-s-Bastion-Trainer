execute if score #ss_archive_job kbt.settings matches 2 if score #ss_slot kbt.settings = #ss_archive_slot kbt.settings in minecraft:the_nether run function kbt:savestate/archive/cancel
execute if score @s kbt.ss_select = #ss_slot kbt.settings run scoreboard players reset @s kbt.ss_select
execute if score @s kbt.ss_rename = #ss_slot kbt.settings run function kbt:savestate/library/rename_clear
execute store result score #ss_current_slot kbt.settings run data get storage kbt:savestate current.slot
execute if score #ss_current_slot kbt.settings = #ss_slot kbt.settings unless score #ss_wait kbt.settings matches 1 run data remove storage kbt:savestate current
data modify storage kbt:savestate_library free append from storage kbt:savestate_library record.slot
execute if score #ss_slot kbt.settings matches 1 run data modify storage kbt:savestate_library records[0] set value {}
execute if score #ss_slot kbt.settings matches 1 run data modify storage kbt:savestate_library snapshots[0] set value {}
execute if score #ss_slot kbt.settings matches 2 run data modify storage kbt:savestate_library records[1] set value {}
execute if score #ss_slot kbt.settings matches 2 run data modify storage kbt:savestate_library snapshots[1] set value {}
execute if score #ss_slot kbt.settings matches 3 run data modify storage kbt:savestate_library records[2] set value {}
execute if score #ss_slot kbt.settings matches 3 run data modify storage kbt:savestate_library snapshots[2] set value {}
execute if score #ss_slot kbt.settings matches 4 run data modify storage kbt:savestate_library records[3] set value {}
execute if score #ss_slot kbt.settings matches 4 run data modify storage kbt:savestate_library snapshots[3] set value {}
execute if score #ss_slot kbt.settings matches 5 run data modify storage kbt:savestate_library records[4] set value {}
execute if score #ss_slot kbt.settings matches 5 run data modify storage kbt:savestate_library snapshots[4] set value {}
execute if score #ss_slot kbt.settings matches 6 run data modify storage kbt:savestate_library records[5] set value {}
execute if score #ss_slot kbt.settings matches 6 run data modify storage kbt:savestate_library snapshots[5] set value {}
execute if score #ss_slot kbt.settings matches 7 run data modify storage kbt:savestate_library records[6] set value {}
execute if score #ss_slot kbt.settings matches 7 run data modify storage kbt:savestate_library snapshots[6] set value {}
execute if score #ss_slot kbt.settings matches 8 run data modify storage kbt:savestate_library records[7] set value {}
execute if score #ss_slot kbt.settings matches 8 run data modify storage kbt:savestate_library snapshots[7] set value {}
execute if score #ss_slot kbt.settings matches 9 run data modify storage kbt:savestate_library records[8] set value {}
execute if score #ss_slot kbt.settings matches 9 run data modify storage kbt:savestate_library snapshots[8] set value {}
execute if score #ss_slot kbt.settings matches 10 run data modify storage kbt:savestate_library records[9] set value {}
execute if score #ss_slot kbt.settings matches 10 run data modify storage kbt:savestate_library snapshots[9] set value {}
execute if score #ss_slot kbt.settings matches 11 run data modify storage kbt:savestate_library records[10] set value {}
execute if score #ss_slot kbt.settings matches 11 run data modify storage kbt:savestate_library snapshots[10] set value {}
execute if score #ss_slot kbt.settings matches 12 run data modify storage kbt:savestate_library records[11] set value {}
execute if score #ss_slot kbt.settings matches 12 run data modify storage kbt:savestate_library snapshots[11] set value {}
tellraw @s [{"text":"Deleted ","color":"gray"},{"nbt":"record.name","storage":"kbt:savestate_library","color":"white"}]

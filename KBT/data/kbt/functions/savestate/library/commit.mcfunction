data modify storage kbt:savestate_library record set value {}
execute store result storage kbt:savestate_library record.slot int 1 run scoreboard players get #ss_slot kbt.settings
data modify storage kbt:savestate_library record.name set value "Unnamed Savestate"
data modify storage kbt:savestate_library record.owner set from storage kbt:savestate current.owner
data modify storage kbt:savestate_library record.mode set from storage kbt:savestate current.mode
execute if data storage kbt:savestate current{mode:1} run data modify storage kbt:savestate_library record.route_id set from storage kbt:savestate current.route.route.id
execute if score #ss_slot kbt.settings matches 1 run data modify storage kbt:savestate_library records[0] set from storage kbt:savestate_library record
execute if score #ss_slot kbt.settings matches 1 run data modify storage kbt:savestate_library snapshots[0] set from storage kbt:savestate current
execute if score #ss_slot kbt.settings matches 2 run data modify storage kbt:savestate_library records[1] set from storage kbt:savestate_library record
execute if score #ss_slot kbt.settings matches 2 run data modify storage kbt:savestate_library snapshots[1] set from storage kbt:savestate current
execute if score #ss_slot kbt.settings matches 3 run data modify storage kbt:savestate_library records[2] set from storage kbt:savestate_library record
execute if score #ss_slot kbt.settings matches 3 run data modify storage kbt:savestate_library snapshots[2] set from storage kbt:savestate current
execute if score #ss_slot kbt.settings matches 4 run data modify storage kbt:savestate_library records[3] set from storage kbt:savestate_library record
execute if score #ss_slot kbt.settings matches 4 run data modify storage kbt:savestate_library snapshots[3] set from storage kbt:savestate current
execute if score #ss_slot kbt.settings matches 5 run data modify storage kbt:savestate_library records[4] set from storage kbt:savestate_library record
execute if score #ss_slot kbt.settings matches 5 run data modify storage kbt:savestate_library snapshots[4] set from storage kbt:savestate current
execute if score #ss_slot kbt.settings matches 6 run data modify storage kbt:savestate_library records[5] set from storage kbt:savestate_library record
execute if score #ss_slot kbt.settings matches 6 run data modify storage kbt:savestate_library snapshots[5] set from storage kbt:savestate current
execute if score #ss_slot kbt.settings matches 7 run data modify storage kbt:savestate_library records[6] set from storage kbt:savestate_library record
execute if score #ss_slot kbt.settings matches 7 run data modify storage kbt:savestate_library snapshots[6] set from storage kbt:savestate current
execute if score #ss_slot kbt.settings matches 8 run data modify storage kbt:savestate_library records[7] set from storage kbt:savestate_library record
execute if score #ss_slot kbt.settings matches 8 run data modify storage kbt:savestate_library snapshots[7] set from storage kbt:savestate current
execute if score #ss_slot kbt.settings matches 9 run data modify storage kbt:savestate_library records[8] set from storage kbt:savestate_library record
execute if score #ss_slot kbt.settings matches 9 run data modify storage kbt:savestate_library snapshots[8] set from storage kbt:savestate current
execute if score #ss_slot kbt.settings matches 10 run data modify storage kbt:savestate_library records[9] set from storage kbt:savestate_library record
execute if score #ss_slot kbt.settings matches 10 run data modify storage kbt:savestate_library snapshots[9] set from storage kbt:savestate current
execute if score #ss_slot kbt.settings matches 11 run data modify storage kbt:savestate_library records[10] set from storage kbt:savestate_library record
execute if score #ss_slot kbt.settings matches 11 run data modify storage kbt:savestate_library snapshots[10] set from storage kbt:savestate current
execute if score #ss_slot kbt.settings matches 12 run data modify storage kbt:savestate_library records[11] set from storage kbt:savestate_library record
execute if score #ss_slot kbt.settings matches 12 run data modify storage kbt:savestate_library snapshots[11] set from storage kbt:savestate current
data remove storage kbt:savestate_library record
data remove storage kbt:savestate_library free[0]

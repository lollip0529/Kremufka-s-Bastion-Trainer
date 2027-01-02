execute store result score #ss_free_slot kbt.settings run data get storage kbt:savestate_library free[0]
execute if score #ss_free_slot kbt.settings >= #ss_free_min kbt.settings if score #ss_free_slot kbt.settings <= #ss_free_max kbt.settings run scoreboard players set #ss_free_count kbt.settings 0
execute if score #ss_free_count kbt.settings matches 1.. run data modify storage kbt:savestate_library free append from storage kbt:savestate_library free[0]
execute if score #ss_free_count kbt.settings matches 1.. run data remove storage kbt:savestate_library free[0]
execute if score #ss_free_count kbt.settings matches 1.. run scoreboard players remove #ss_free_count kbt.settings 1
execute if score #ss_free_count kbt.settings matches 1.. run function kbt:savestate/library/rotate_free

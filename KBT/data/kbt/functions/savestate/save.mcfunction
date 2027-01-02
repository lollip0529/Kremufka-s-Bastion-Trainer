execute unless score #ss_lib_ready kbt.settings matches 1 run tellraw @s {"text":"Savestates are still loading.","color":"yellow"}
scoreboard players set #ss_free_slot kbt.settings 0
execute if score #ss_lib_ready kbt.settings matches 1 if data storage kbt:savestate_library free[0] run function kbt:savestate/library/find_free
execute if score #ss_lib_ready kbt.settings matches 1 unless score #ss_free_slot kbt.settings matches 1..12 run tellraw @s {"text":"All 12 savestate slots are in use. Delete one in Save Start to make room.","color":"yellow"}
execute if score #ss_lib_ready kbt.settings matches 1 if score #ss_free_slot kbt.settings matches 1..12 run function kbt:savestate/save_check

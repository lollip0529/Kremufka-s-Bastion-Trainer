execute store result storage kbt:general_practice scenario.bastion int 1 run scoreboard players get #run_type kbt.settings
execute store result storage kbt:general_practice scenario.spawn int 1 run scoreboard players get #spawn_pick kbt.settings
data modify storage kbt:general_practice scenario.ready set value 1b
execute if score #arena_pad kbt.settings matches 1..2 store result storage kbt:general_practice scenario.pad byte 1 run scoreboard players get #arena_pad kbt.settings
data remove storage kbt:general_practice scenario.custom_spawn
execute if data storage kbt:custom_spawns active run data modify storage kbt:general_practice scenario.custom_spawn set from storage kbt:custom_spawns active
execute if data storage kbt:share arena.rerolls[0] run data modify storage kbt:general_practice scenario.rerolls set from storage kbt:share arena.rerolls

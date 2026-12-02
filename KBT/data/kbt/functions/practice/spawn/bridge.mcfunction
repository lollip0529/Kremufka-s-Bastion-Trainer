scoreboard players operation #spawn_pick kbt.settings = #bridge_spawn kbt.settings
data remove storage kbt:custom_spawns active
scoreboard players set #cs_type kbt.settings 0
execute if score #spawn_pick kbt.settings matches 10 run function kbt:practice/spawn/custom/start
execute if score #spawn_pick kbt.settings matches 0 run function kbt:practice/spawn/random_bridge
execute if score #spawn_pick kbt.settings matches 1 run tp @a[tag=kbt.start_player] 965.5 165 1001.5
execute if score #spawn_pick kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1010.5 165 1010.5
execute if score #spawn_pick kbt.settings matches 3 run tp @a[tag=kbt.start_player] 1002.5 178 996.5
execute if score #spawn_pick kbt.settings matches 4 run tp @a[tag=kbt.start_player] 1007.5 173 994.5
execute if score #spawn_pick kbt.settings matches 5 run tp @a[tag=kbt.start_player] 1007.5 175 1017.5
execute if score #spawn_pick kbt.settings matches 6 run tp @a[tag=kbt.start_player] 969.5 156 1006.5
execute if score #spawn_pick kbt.settings matches 7 run tp @a[tag=kbt.start_player] 1013.5 156 1007.5
execute if score #spawn_pick kbt.settings matches 8 run tp @a[tag=kbt.start_player] 1006.5 182 992.5
execute if score #spawn_pick kbt.settings matches 9 run tp @a[tag=kbt.start_player] 1005.5 182 1020.5

execute if score #run_floor kbt.settings matches 2 as @a[tag=kbt.start_player] at @s run function kbt:arena/buried/spawn_safe

scoreboard players operation #spawn_pick kbt.settings = #bridge_spawn kbt.settings
data remove storage kbt:custom_spawns active
scoreboard players set #cs_type kbt.settings 0
execute if score #spawn_pick kbt.settings matches 10 run function kbt:practice/spawn/custom/start
execute if score #spawn_pick kbt.settings matches 0 run function kbt:practice/spawn/random_bridge
execute if score #spawn_pick kbt.settings matches 1 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 965.5 165 1001.5
execute if score #spawn_pick kbt.settings matches 1 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 1989.5 165 1001.5
execute if score #spawn_pick kbt.settings matches 1 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1477.5 165 1001.5
execute if score #spawn_pick kbt.settings matches 2 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 1010.5 165 1010.5
execute if score #spawn_pick kbt.settings matches 2 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2034.5 165 1010.5
execute if score #spawn_pick kbt.settings matches 2 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1522.5 165 1010.5
execute if score #spawn_pick kbt.settings matches 3 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 1002.5 178 996.5
execute if score #spawn_pick kbt.settings matches 3 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2026.5 178 996.5
execute if score #spawn_pick kbt.settings matches 3 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1514.5 178 996.5
execute if score #spawn_pick kbt.settings matches 4 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 1007.5 173 994.5
execute if score #spawn_pick kbt.settings matches 4 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2031.5 173 994.5
execute if score #spawn_pick kbt.settings matches 4 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1519.5 173 994.5
execute if score #spawn_pick kbt.settings matches 5 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 1007.5 175 1017.5
execute if score #spawn_pick kbt.settings matches 5 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2031.5 175 1017.5
execute if score #spawn_pick kbt.settings matches 5 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1519.5 175 1017.5
execute if score #spawn_pick kbt.settings matches 6 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 969.5 156 1006.5
execute if score #spawn_pick kbt.settings matches 6 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 1993.5 156 1006.5
execute if score #spawn_pick kbt.settings matches 6 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1481.5 156 1006.5
execute if score #spawn_pick kbt.settings matches 7 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 1013.5 156 1007.5
execute if score #spawn_pick kbt.settings matches 7 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2037.5 156 1007.5
execute if score #spawn_pick kbt.settings matches 7 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1525.5 156 1007.5
execute if score #spawn_pick kbt.settings matches 8 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 1006.5 182 992.5
execute if score #spawn_pick kbt.settings matches 8 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2030.5 182 992.5
execute if score #spawn_pick kbt.settings matches 8 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1518.5 182 992.5
execute if score #spawn_pick kbt.settings matches 9 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 1005.5 182 1020.5
execute if score #spawn_pick kbt.settings matches 9 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2029.5 182 1020.5
execute if score #spawn_pick kbt.settings matches 9 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1517.5 182 1020.5

execute if score #run_floor kbt.settings matches 2 as @a[tag=kbt.start_player] at @s run function kbt:arena/buried/spawn_safe

scoreboard players operation #spawn_pick kbt.settings = #stables_spawn kbt.settings
data remove storage kbt:custom_spawns active
scoreboard players set #cs_type kbt.settings 3
execute if score #spawn_pick kbt.settings matches 8 run function kbt:practice/spawn/custom/start
execute if score #spawn_pick kbt.settings matches 0 run function kbt:practice/spawn/random_stables
execute if score #spawn_pick kbt.settings matches 1 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 999.5 154 1014.5
execute if score #spawn_pick kbt.settings matches 1 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2023.5 154 1014.5
execute if score #spawn_pick kbt.settings matches 1 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1511.5 154 1014.5
execute if score #spawn_pick kbt.settings matches 2 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 991.5 133 1020.5
execute if score #spawn_pick kbt.settings matches 2 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2015.5 133 1020.5
execute if score #spawn_pick kbt.settings matches 2 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1503.5 133 1020.5
execute if score #spawn_pick kbt.settings matches 3 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 987.5 141 1008.5
execute if score #spawn_pick kbt.settings matches 3 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2011.5 141 1008.5
execute if score #spawn_pick kbt.settings matches 3 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1499.5 141 1008.5
execute if score #spawn_pick kbt.settings matches 4 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 988.5 151 1019.5
execute if score #spawn_pick kbt.settings matches 4 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2012.5 151 1019.5
execute if score #spawn_pick kbt.settings matches 4 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1500.5 151 1019.5
execute if score #spawn_pick kbt.settings matches 5 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 988.5 161 1023.5
execute if score #spawn_pick kbt.settings matches 5 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2012.5 161 1023.5
execute if score #spawn_pick kbt.settings matches 5 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1500.5 161 1023.5
execute if score #spawn_pick kbt.settings matches 6 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 990.5 161 1007.5
execute if score #spawn_pick kbt.settings matches 6 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2014.5 161 1007.5
execute if score #spawn_pick kbt.settings matches 6 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1502.5 161 1007.5
execute if score #spawn_pick kbt.settings matches 7 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 988.5 161 991.5
execute if score #spawn_pick kbt.settings matches 7 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2012.5 161 991.5
execute if score #spawn_pick kbt.settings matches 7 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1500.5 161 991.5

execute if score #spawn_pick kbt.settings matches 5..7 as @a[tag=kbt.start_player] at @s unless block ~ ~ ~ minecraft:air if block ~ ~1 ~ minecraft:air if block ~ ~2 ~ minecraft:air run tp @s ~ ~1 ~

execute if score #run_floor kbt.settings matches 2 as @a[tag=kbt.start_player] at @s run function kbt:arena/buried/spawn_safe

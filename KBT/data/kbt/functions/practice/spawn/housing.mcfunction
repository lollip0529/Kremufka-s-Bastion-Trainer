scoreboard players operation #spawn_pick kbt.settings = #housing_spawn kbt.settings
data remove storage kbt:custom_spawns active
scoreboard players set #cs_type kbt.settings 2
execute if score #spawn_pick kbt.settings matches 7 run function kbt:practice/spawn/custom/start
execute if score #spawn_pick kbt.settings matches 0 run function kbt:practice/spawn/random_housing
execute if score #spawn_pick kbt.settings matches 1 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 990.5 135 1017.5
execute if score #spawn_pick kbt.settings matches 1 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2014.5 135 1017.5
execute if score #spawn_pick kbt.settings matches 1 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1502.5 135 1017.5
execute if score #spawn_pick kbt.settings matches 2 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 988.5 146 1017.5
execute if score #spawn_pick kbt.settings matches 2 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2012.5 146 1017.5
execute if score #spawn_pick kbt.settings matches 2 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1500.5 146 1017.5
execute if score #spawn_pick kbt.settings matches 3 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 991.5 157 1018.5
execute if score #spawn_pick kbt.settings matches 3 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2015.5 157 1018.5
execute if score #spawn_pick kbt.settings matches 3 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1503.5 157 1018.5
execute if score #spawn_pick kbt.settings matches 4 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 988.5 177 1019.5
execute if score #spawn_pick kbt.settings matches 4 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2012.5 177 1019.5
execute if score #spawn_pick kbt.settings matches 4 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1500.5 177 1019.5
execute if score #spawn_pick kbt.settings matches 5 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 987.5 170 1015.5
execute if score #spawn_pick kbt.settings matches 5 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2011.5 170 1015.5
execute if score #spawn_pick kbt.settings matches 5 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1499.5 170 1015.5
execute if score #spawn_pick kbt.settings matches 6 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 1023.5 130 1016.5
execute if score #spawn_pick kbt.settings matches 6 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2047.5 130 1016.5
execute if score #spawn_pick kbt.settings matches 6 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1535.5 130 1016.5

execute if score #run_floor kbt.settings matches 2 as @a[tag=kbt.start_player] at @s run function kbt:arena/buried/spawn_safe

scoreboard players operation #spawn_pick kbt.settings = #treasure_spawn kbt.settings
data remove storage kbt:custom_spawns active
scoreboard players set #cs_type kbt.settings 1
execute if score #spawn_pick kbt.settings matches 7 run function kbt:practice/spawn/custom/start
execute if score #spawn_pick kbt.settings matches 0 run function kbt:practice/spawn/random_treasure
execute if score #spawn_pick kbt.settings matches 1 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 994.5 159 990.5
execute if score #spawn_pick kbt.settings matches 1 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2018.5 159 990.5
execute if score #spawn_pick kbt.settings matches 1 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1506.5 159 990.5
execute if score #spawn_pick kbt.settings matches 2 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 1007.5 175 991.5
execute if score #spawn_pick kbt.settings matches 2 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2031.5 175 991.5
execute if score #spawn_pick kbt.settings matches 2 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1519.5 175 991.5
execute if score #spawn_pick kbt.settings matches 3 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 1010.5 168 995.5
execute if score #spawn_pick kbt.settings matches 3 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2034.5 168 995.5
execute if score #spawn_pick kbt.settings matches 3 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1522.5 168 995.5
execute if score #spawn_pick kbt.settings matches 4 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 997.5 194 969.5
execute if score #spawn_pick kbt.settings matches 4 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2021.5 194 969.5
execute if score #spawn_pick kbt.settings matches 4 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1509.5 194 969.5
execute if score #spawn_pick kbt.settings matches 5 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 1009.5 195 971.5
execute if score #spawn_pick kbt.settings matches 5 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2033.5 195 971.5
execute if score #spawn_pick kbt.settings matches 5 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1521.5 195 971.5
execute if score #spawn_pick kbt.settings matches 6 unless score #arena_pad kbt.settings matches 1..2 run tp @a[tag=kbt.start_player] 1021.5 136 1011.5
execute if score #spawn_pick kbt.settings matches 6 if score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] 2045.5 136 1011.5
execute if score #spawn_pick kbt.settings matches 6 if score #arena_pad kbt.settings matches 2 run tp @a[tag=kbt.start_player] 1533.5 136 1011.5

execute if score #run_floor kbt.settings matches 2 as @a[tag=kbt.start_player] at @s run function kbt:arena/buried/spawn_safe

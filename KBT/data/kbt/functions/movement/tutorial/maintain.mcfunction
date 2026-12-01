execute positioned 1000 130.9 -997 run tp @e[type=minecraft:armor_stand,tag=kbt.movement_lobby_marker,name=Start,distance=..0.15] 1000 130.7 -997
execute unless entity @e[type=minecraft:armor_stand,tag=kbt.mv_tutorial,distance=..0.04] run function kbt:movement/tutorial/create
execute positioned 999.9 131.3 -997 unless entity @e[type=minecraft:pufferfish,tag=kbt.mv_tutorial,distance=..0.04] run function kbt:movement/tutorial/create
execute positioned 1000.15 131.3 -997 unless entity @e[type=minecraft:pufferfish,tag=kbt.mv_tutorial,distance=..0.04] run function kbt:movement/tutorial/create
execute positioned 1000.4 131.3 -997 unless entity @e[type=minecraft:pufferfish,tag=kbt.mv_tutorial,distance=..0.04] run function kbt:movement/tutorial/create
execute positioned 1000.65 131.3 -997 unless entity @e[type=minecraft:pufferfish,tag=kbt.mv_tutorial,distance=..0.04] run function kbt:movement/tutorial/create
execute positioned 1000.9 131.3 -997 unless entity @e[type=minecraft:pufferfish,tag=kbt.mv_tutorial,distance=..0.04] run function kbt:movement/tutorial/create

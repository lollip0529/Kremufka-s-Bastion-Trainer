execute positioned ~ ~ ~-0.6 if block ~ ~ ~ #minecraft:signs run setblock ~ ~ ~ minecraft:air
execute positioned ~ ~ ~-0.6 run kill @e[type=minecraft:armor_stand,tag=kbt.loadout_label,distance=..0.45]
execute positioned ~ ~ ~-0.6 run kill @e[type=minecraft:pufferfish,tag=kbt.loadout_hitbox,distance=..0.45]
execute unless entity @e[type=minecraft:armor_stand,tag=kbt.loadout_label,distance=..0.01] run function kbt:loadout/button/create
execute positioned ~-0.35 ~0.25 ~ unless entity @e[type=minecraft:pufferfish,tag=kbt.loadout_hitbox,distance=..0.01] positioned ~0.35 ~-0.25 ~ run function kbt:loadout/button/create
execute positioned ~ ~0.25 ~ unless entity @e[type=minecraft:pufferfish,tag=kbt.loadout_hitbox,distance=..0.01] positioned ~ ~-0.25 ~ run function kbt:loadout/button/create
execute positioned ~0.35 ~0.25 ~ unless entity @e[type=minecraft:pufferfish,tag=kbt.loadout_hitbox,distance=..0.01] positioned ~-0.35 ~-0.25 ~ run function kbt:loadout/button/create
execute if score #kbt_tick100 kbt.settings matches 0 as @e[type=minecraft:pufferfish,tag=kbt.loadout_hitbox,distance=..1] run data merge entity @s {Air:300s,PuffState:0,Health:1024.0f,Motion:[0.0d,0.0d,0.0d]}

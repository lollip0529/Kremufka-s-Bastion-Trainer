execute if score #kbt_tick20 kbt.settings matches 0 positioned -1000 130 1001 if entity @a[distance=..24] run function kbt:routes/lobby/buttons/maintain
execute if score #kbt_tick100 kbt.settings matches 0 as @e[type=minecraft:pufferfish,tag=kbt.route_lobby_hitbox] run data merge entity @s {Air:300s,PuffState:0,Health:1024.0f,Motion:[0.0d,0.0d,0.0d]}
execute positioned -995.5 129 1001.5 run function kbt:routes/lobby/editor/tick

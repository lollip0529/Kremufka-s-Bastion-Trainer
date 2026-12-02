tag @s add kbt.route_lobby_clicker
execute as @e[type=minecraft:pufferfish,tag=kbt.route_lobby_hitbox,distance=..6,sort=nearest,limit=1,scores={kbt.ui_cd=0},nbt=!{HurtTime:0s}] at @s run function kbt:routes/lobby/buttons/click
tag @s remove kbt.route_lobby_clicker

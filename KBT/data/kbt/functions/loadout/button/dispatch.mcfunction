tag @s add kbt.loadout_clicker
execute as @e[type=minecraft:pufferfish,tag=kbt.loadout_hitbox,distance=..6,sort=nearest,limit=1,scores={kbt.ui_cd=0},nbt=!{HurtTime:0s}] at @s run function kbt:loadout/button/click
tag @s remove kbt.loadout_clicker

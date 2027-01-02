scoreboard players set @e[type=minecraft:pufferfish,tag=kbt.loadout_hitbox,distance=..1] kbt.ui_cd 10
data merge entity @s {Health:1024.0f,HurtTime:0s,Motion:[0.0d,0.0d,0.0d]}
execute as @a[tag=kbt.loadout_clicker,limit=1,distance=..6] at @s run function kbt:loadout/menu

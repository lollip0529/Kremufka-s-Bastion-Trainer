# The four sides may be air or netherrack independently. Leave other neighbors on the full copy path.
execute if block ~-1 ~ ~ minecraft:air if blocks ~-1 ~ ~ ~-1 254 ~ ~-1 ~1 ~ all if blocks ~-1 ~ ~ ~-1 255 ~14 ~-1 ~ ~1 all run scoreboard players add #rp_faces kbt.settings 1
execute if block ~-1 ~ ~ minecraft:netherrack if blocks ~-1 ~ ~ ~-1 254 ~ ~-1 ~1 ~ all if blocks ~-1 ~ ~ ~-1 255 ~14 ~-1 ~ ~1 all run scoreboard players add #rp_faces kbt.settings 1
execute if block ~16 ~ ~ minecraft:air if blocks ~16 ~ ~ ~16 254 ~ ~16 ~1 ~ all if blocks ~16 ~ ~ ~16 255 ~14 ~16 ~ ~1 all run scoreboard players add #rp_faces kbt.settings 1
execute if block ~16 ~ ~ minecraft:netherrack if blocks ~16 ~ ~ ~16 254 ~ ~16 ~1 ~ all if blocks ~16 ~ ~ ~16 255 ~14 ~16 ~ ~1 all run scoreboard players add #rp_faces kbt.settings 1
execute if block ~ ~ ~-1 minecraft:air if blocks ~ ~ ~-1 ~ 254 ~-1 ~ ~1 ~-1 all if blocks ~ ~ ~-1 ~14 255 ~-1 ~1 ~ ~-1 all run scoreboard players add #rp_faces kbt.settings 1
execute if block ~ ~ ~-1 minecraft:netherrack if blocks ~ ~ ~-1 ~ 254 ~-1 ~ ~1 ~-1 all if blocks ~ ~ ~-1 ~14 255 ~-1 ~1 ~ ~-1 all run scoreboard players add #rp_faces kbt.settings 1
execute if block ~ ~ ~16 minecraft:air if blocks ~ ~ ~16 ~ 254 ~16 ~ ~1 ~16 all if blocks ~ ~ ~16 ~14 255 ~16 ~1 ~ ~16 all run scoreboard players add #rp_faces kbt.settings 1
execute if block ~ ~ ~16 minecraft:netherrack if blocks ~ ~ ~16 ~ 254 ~16 ~ ~1 ~16 all if blocks ~ ~ ~16 ~14 255 ~16 ~1 ~ ~16 all run scoreboard players add #rp_faces kbt.settings 1

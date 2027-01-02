# Keep the full section for observers and other neighbors of the air above the floor.
execute if blocks ~-1 ~1 ~-1 ~15 ~16 ~16 ~ ~1 ~-1 all if blocks ~ ~1 ~-1 ~ ~16 ~15 ~ ~1 ~ all if blocks ~ ~1 ~ ~ ~15 ~ ~ ~2 ~ all run scoreboard players set #rp_floor_air kbt.settings 1

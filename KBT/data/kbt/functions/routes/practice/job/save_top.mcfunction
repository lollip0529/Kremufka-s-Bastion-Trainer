# Prove a uniform upper volume by comparing adjacent X slices, then Z columns and one vertical line.
scoreboard players set #rp_faces kbt.settings 0
execute if blocks ~ ~ ~ ~ 254 ~ ~ ~1 ~ all if blocks ~ ~ ~ ~ 255 ~14 ~ ~ ~1 all if blocks ~ ~ ~ ~14 255 ~15 ~1 ~ ~ all run function kbt:routes/practice/job/save_border

# Keep one matching layer in the clone so boundary blocks get the same updates.
execute if score #rp_keep kbt.settings matches 128 positioned ~ ~1 ~ run function kbt:routes/practice/job/save_top
execute if score #rp_keep kbt.settings matches 128 if score #rp_faces kbt.settings matches 4 run scoreboard players set #rp_keep kbt.settings 2
execute if score #rp_keep kbt.settings matches 128 positioned ~ ~32 ~ run function kbt:routes/practice/job/save_top
execute if score #rp_keep kbt.settings matches 128 if score #rp_faces kbt.settings matches 4 run scoreboard players set #rp_keep kbt.settings 33
execute if score #rp_keep kbt.settings matches 128 positioned ~ ~64 ~ run function kbt:routes/practice/job/save_top
execute if score #rp_keep kbt.settings matches 128 if score #rp_faces kbt.settings matches 4 run scoreboard players set #rp_keep kbt.settings 65
execute if score #rp_keep kbt.settings matches 128 positioned ~ ~80 ~ run function kbt:routes/practice/job/save_top
execute if score #rp_keep kbt.settings matches 128 if score #rp_faces kbt.settings matches 4 run scoreboard players set #rp_keep kbt.settings 81

execute if score #ss_archive_step kbt.settings matches 0 run forceload remove ~-16 ~ ~127 ~127
execute if score #ss_archive_step kbt.settings matches 1 run forceload add ~-16 ~ ~127 ~127
execute if score #ss_archive_step kbt.settings matches 2 if blocks ~-2 ~ ~ ~127 ~ ~127 ~-2 ~ ~ all run function kbt:savestate/archive/transfer

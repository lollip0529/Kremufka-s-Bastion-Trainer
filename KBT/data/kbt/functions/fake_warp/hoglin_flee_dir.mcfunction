data modify storage kbt:fake_warp pos set from entity @s Pos
execute store result score #fw_py kbt.settings run data get storage kbt:fake_warp pos[1] 1
scoreboard players operation #fw_py kbt.settings -= #fw_sy kbt.settings
execute if score #fw_py kbt.settings matches -3..3 run function kbt:fake_warp/hoglin_flee_vec

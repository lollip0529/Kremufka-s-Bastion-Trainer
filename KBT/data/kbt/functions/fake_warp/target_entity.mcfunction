data modify storage kbt:fake_warp pos set from entity @s Pos
execute store result score #fw_ty kbt.settings run data get storage kbt:fake_warp pos[1] 1
scoreboard players operation #fw_dy kbt.settings = #fw_ty kbt.settings
scoreboard players operation #fw_dy kbt.settings -= #fw_sy kbt.settings
execute if score #fw_dy kbt.settings matches -3..3 run function kbt:fake_warp/target_entity_accept

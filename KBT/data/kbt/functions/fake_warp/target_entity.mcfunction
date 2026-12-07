execute store result score #fw_ty kbt.settings run data get entity @s Pos[1]
scoreboard players operation #fw_dy kbt.settings = #fw_ty kbt.settings
scoreboard players operation #fw_dy kbt.settings -= #fw_sy kbt.settings
execute if score #fw_dy kbt.settings matches -3..3 run function kbt:fake_warp/target_entity_accept

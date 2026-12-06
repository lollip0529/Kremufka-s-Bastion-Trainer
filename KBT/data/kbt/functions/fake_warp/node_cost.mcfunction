scoreboard players operation @s kbt.fw_g = #fw_cost kbt.settings
execute store result score #fw_dx kbt.settings run data get entity @s Pos[0]
execute store result score #fw_dz kbt.settings run data get entity @s Pos[2]
scoreboard players operation #fw_dx kbt.settings -= #fw_gx kbt.settings
scoreboard players operation #fw_dz kbt.settings -= #fw_gz kbt.settings
execute if score #fw_dx kbt.settings matches ..-1 run scoreboard players operation #fw_dx kbt.settings *= #fw_neg kbt.settings
execute if score #fw_dz kbt.settings matches ..-1 run scoreboard players operation #fw_dz kbt.settings *= #fw_neg kbt.settings
scoreboard players operation @s kbt.fw_h = #fw_dx kbt.settings
scoreboard players operation @s kbt.fw_h += #fw_dz kbt.settings
scoreboard players operation @s kbt.fw_h *= #fw_ten kbt.settings
scoreboard players operation @s kbt.fw_f = @s kbt.fw_g
scoreboard players operation @s kbt.fw_f += @s kbt.fw_h

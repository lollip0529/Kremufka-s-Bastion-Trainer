execute store result score #fw_px kbt.settings run data get entity @s Pos[0]
execute store result score #fw_pz kbt.settings run data get entity @s Pos[2]
scoreboard players operation #fw_fx kbt.settings = #fw_sx kbt.settings
scoreboard players operation #fw_fx kbt.settings -= #fw_px kbt.settings
scoreboard players operation #fw_fz kbt.settings = #fw_sz kbt.settings
scoreboard players operation #fw_fz kbt.settings -= #fw_pz kbt.settings
scoreboard players set #fw_flee_ok kbt.settings 1

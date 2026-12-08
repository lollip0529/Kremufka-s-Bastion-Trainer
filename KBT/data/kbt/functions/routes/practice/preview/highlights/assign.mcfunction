execute store result score @s kbt.rp_hint run data get entity @s UUID[0]
scoreboard players set #rp_hint_groups kbt.settings 5
scoreboard players operation @s kbt.rp_hint %= #rp_hint_groups kbt.settings
execute if score @s kbt.rp_hint matches ..-1 run scoreboard players add @s kbt.rp_hint 5

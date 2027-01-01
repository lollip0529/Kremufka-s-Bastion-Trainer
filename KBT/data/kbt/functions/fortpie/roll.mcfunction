scoreboard players operation #fort_distance kbt.settings = #blaze kbt.settings
scoreboard players remove #fort_distance kbt.settings 1
execute store result score #fort_angle kbt.settings run data get entity @s UUID[0]
scoreboard players set #fort_3600 kbt.settings 3600
scoreboard players operation #fort_angle kbt.settings %= #fort_3600 kbt.settings
execute store result entity @s Rotation[0] float 0.1 run scoreboard players get #fort_angle kbt.settings
execute if score #blaze kbt.settings matches 0 store result score #fort_distance kbt.settings run data get entity @s UUID[1]
execute if score #blaze kbt.settings matches 0 run scoreboard players set #fort_four kbt.settings 4
execute if score #blaze kbt.settings matches 0 run scoreboard players operation #fort_distance kbt.settings %= #fort_four kbt.settings
execute if score #blaze kbt.settings matches 0 if score #fort_distance kbt.settings matches ..-1 run scoreboard players add #fort_distance kbt.settings 4
execute if score #blaze kbt.settings matches 0 run scoreboard players add #fort_distance kbt.settings 1
execute if score #fort_distance kbt.settings matches 1 at @s positioned ^ ^ ^64 align xz run function kbt:fortpie/hold
execute if score #fort_distance kbt.settings matches 2 at @s positioned ^ ^ ^128 align xz run function kbt:fortpie/hold
execute if score #fort_distance kbt.settings matches 3 at @s positioned ^ ^ ^192 align xz run function kbt:fortpie/hold
execute if score #fort_distance kbt.settings matches 4 at @s positioned ^ ^ ^256 align xz run function kbt:fortpie/hold
schedule function kbt:fortpie/prepare 2t replace

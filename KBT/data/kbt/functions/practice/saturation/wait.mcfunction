scoreboard players operation #sat_player_id kbt.settings = @s kbt.sat_id
tag @s add kbt.sat_current
execute in minecraft:the_nether as @e[type=minecraft:armor_stand,tag=kbt.sat_anchor] if score @s kbt.sat_id = #sat_player_id kbt.settings at @s run tp @a[tag=kbt.sat_current,limit=1] ~ ~ ~
tag @s remove kbt.sat_current
execute store result score #sat_current kbt.settings run data get entity @s foodSaturationLevel
execute if score #sat_current kbt.settings = @s kbt.saturation run function kbt:practice/saturation/ready
execute if score #sat_current kbt.settings < @s kbt.saturation run effect give @s minecraft:saturation 1 19 true
execute if score #sat_current kbt.settings > @s kbt.saturation run effect give @s minecraft:hunger 1 255 true
execute if entity @s[tag=kbt.sat_pending] run title @s actionbar [{"text":"Preparing saturation: ","color":"yellow"},{"score":{"name":"@s","objective":"kbt.saturation"}}]

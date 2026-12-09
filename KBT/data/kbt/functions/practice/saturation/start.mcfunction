execute if entity @s[tag=kbt.sat_pending] run function kbt:practice/saturation/cancel
effect clear @s minecraft:hunger
scoreboard players operation @s kbt.saturation = #saturation kbt.settings
execute unless score @s kbt.saturation matches 0..20 run scoreboard players set @s kbt.saturation 5
scoreboard players set #sat_done_instant kbt.settings 0
function kbt:practice/saturation/read
execute unless score #sat_ready kbt.settings matches 1 run function kbt:practice/saturation/apply
execute unless score #sat_ready kbt.settings matches 1 unless score #sat_done_instant kbt.settings matches 1 at @s run function kbt:practice/saturation/begin

scoreboard players set #loot_arming kbt.settings 1
scoreboard players set #loot_duplicate kbt.settings 0
tag @s remove kbt.loot_duplicate
tag @s add kbt.loot_new
function kbt:routes/practice/loot/open
tag @s remove kbt.loot_new
execute if score #loot_duplicate kbt.settings matches 1 run scoreboard players set @s kbt.rp_done 1
execute if score #loot_duplicate kbt.settings matches 1 run tag @s add kbt.loot_duplicate
execute unless score #loot_duplicate kbt.settings matches 1 run scoreboard players add #rp_remaining kbt.settings 1
scoreboard players set #loot_arming kbt.settings 0

tag @a[scores={kbt.open_chest=1..}] add kbt.chest_opened
execute as @a[tag=kbt.chest_opened] at @s run function kbt:routes/practice/loot/opened
execute as @a[tag=kbt.chest_opened] at @s run function kbt:settings/open/start
scoreboard players set @a[scores={kbt.open_chest=1..}] kbt.open_chest 0
tag @a remove kbt.chest_opened

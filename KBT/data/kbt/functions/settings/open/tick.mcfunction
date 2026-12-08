execute as @a[scores={kbt.open_chest=1..}] at @s run function kbt:settings/open/start
scoreboard players set @a[scores={kbt.open_chest=1..}] kbt.open_chest 0

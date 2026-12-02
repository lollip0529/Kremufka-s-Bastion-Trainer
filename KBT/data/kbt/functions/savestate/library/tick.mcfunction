execute if score #ss_archive_job kbt.settings matches 1.. in minecraft:the_nether run function kbt:savestate/archive/tick
execute in minecraft:the_nether run function kbt:savestate/library/button/tick
execute as @a[scores={kbt.ss_menu=1..}] at @s run function kbt:savestate/library/input

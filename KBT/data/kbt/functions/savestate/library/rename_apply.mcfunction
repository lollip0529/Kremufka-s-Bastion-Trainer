execute unless score @s kbt.ss_rename matches 1..12 run tellraw @s {"text":"Click Rename beside a savestate first.","color":"yellow"}
execute if score @s kbt.ss_rename matches 1..12 run function kbt:savestate/library/rename_read

advancement revoke @s only kbt:savestate/save_start_click
execute at @s if entity @s[predicate=kbt:in_nether] positioned 21 129.5 32 if entity @s[distance=..6] unless score @s kbt.ss_cd matches 1.. run function kbt:savestate/library/button/open

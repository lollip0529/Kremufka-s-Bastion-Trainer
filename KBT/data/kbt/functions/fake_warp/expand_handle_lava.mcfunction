execute if entity @s[tag=!kbt.fw_from_lava] run tag @s remove kbt.fw_open
execute if entity @s[tag=kbt.fw_from_lava] run scoreboard players add @s kbt.fw_g 4096000
execute if entity @s[tag=kbt.fw_from_lava] run function kbt:fake_warp/recompute_f
scoreboard players set #fw_cur_haz kbt.settings 99

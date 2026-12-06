execute if score @s kbt.fw_mode matches 0 run gamemode survival @s
execute if score @s kbt.fw_mode matches 1 run gamemode creative @s
execute if score @s kbt.fw_mode matches 2 run gamemode adventure @s
execute if score @s kbt.fw_mode matches 3 run gamemode spectator @s
title @s actionbar {"text":""}
tag @s remove kbt.fw_owner

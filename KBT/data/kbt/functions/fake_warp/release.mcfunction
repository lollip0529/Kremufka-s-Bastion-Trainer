execute store result storage kbt:fake_warp patch.NoAI byte 1 run scoreboard players get @s kbt.fw_ai
execute store result storage kbt:fake_warp patch.NoGravity byte 1 run scoreboard players get @s kbt.fw_grav
execute store result storage kbt:fake_warp patch.Invulnerable byte 1 run scoreboard players get @s kbt.fw_inv
data modify entity @s {} merge from storage kbt:fake_warp patch
tag @s remove kbt.fw_mob
tag @s remove kbt.fw_pending
tag @s remove kbt.fw_current

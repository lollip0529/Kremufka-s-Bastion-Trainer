summon minecraft:armor_stand ~ ~ ~ {Tags:["kbt.fw_helper","kbt.fw_node","kbt.fw_open","kbt.fw_new"],Marker:1b,Invisible:1b,NoGravity:1b,Invulnerable:1b}
execute as @e[tag=kbt.fw_new,limit=1] run function kbt:fake_warp/node_scores
tag @e[tag=kbt.fw_new] remove kbt.fw_new
scoreboard players add #fw_serial kbt.settings 1

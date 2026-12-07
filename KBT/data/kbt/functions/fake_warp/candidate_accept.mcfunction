execute if score #fw_is_flat_or_drop kbt.settings matches 1 run scoreboard players set #fw_card_ok kbt.settings 1
scoreboard players add #fw_serial kbt.settings 1
execute in minecraft:the_end run summon minecraft:armor_stand ~ ~ ~ {Tags:["kbt.fw_helper","kbt.fw_node","kbt.fw_open","kbt.fw_new"],Marker:1b,Invisible:1b,NoGravity:1b,Invulnerable:1b}
execute in minecraft:the_end as @e[type=minecraft:armor_stand,tag=kbt.fw_new,distance=..0.05,limit=1] run function kbt:fake_warp/node_scores

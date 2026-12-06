scoreboard players add #sat_next_id kbt.settings 1
scoreboard players operation @s kbt.sat_id = #sat_next_id kbt.settings
summon minecraft:armor_stand ~ ~ ~ {Tags:["kbt.sat_anchor","kbt.sat_anchor_new"],Invisible:1b,Marker:1b,NoGravity:1b,Invulnerable:1b}
scoreboard players operation @e[type=minecraft:armor_stand,tag=kbt.sat_anchor_new,limit=1] kbt.sat_id = @s kbt.sat_id
tag @e[type=minecraft:armor_stand,tag=kbt.sat_anchor_new] remove kbt.sat_anchor_new
tag @s add kbt.sat_pending
gamemode adventure @s

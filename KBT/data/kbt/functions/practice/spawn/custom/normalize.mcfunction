execute if score #arena_pad kbt.settings matches 1 at @s run summon minecraft:armor_stand ~-1024 ~ ~ {Tags:["kbt.cs_origin"],Marker:1b,Invisible:1b,NoGravity:1b,Invulnerable:1b}
execute if score #arena_pad kbt.settings matches 2 at @s run summon minecraft:armor_stand ~-512 ~ ~ {Tags:["kbt.cs_origin"],Marker:1b,Invisible:1b,NoGravity:1b,Invulnerable:1b}
data modify storage kbt:custom_spawns entry.pos set from entity @e[type=minecraft:armor_stand,tag=kbt.cs_origin,limit=1] Pos
kill @e[type=minecraft:armor_stand,tag=kbt.cs_origin]

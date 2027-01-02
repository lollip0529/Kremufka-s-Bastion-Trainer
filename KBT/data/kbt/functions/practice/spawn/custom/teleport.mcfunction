kill @e[type=minecraft:armor_stand,tag=kbt.custom_spawn_target]
summon minecraft:armor_stand 1000 250 1000 {Tags:["kbt.custom_spawn_target"],Marker:1b,Invisible:1b,NoGravity:1b,Invulnerable:1b}
data modify entity @e[type=minecraft:armor_stand,tag=kbt.custom_spawn_target,limit=1] Pos set from storage kbt:custom_spawns active.pos
data modify entity @e[type=minecraft:armor_stand,tag=kbt.custom_spawn_target,limit=1] Rotation set from storage kbt:custom_spawns active.rotation
execute unless data storage kbt:custom_spawns active{bastion_shift:1b} unless data storage kbt:custom_spawns active{housing_shift:1b} as @e[type=minecraft:armor_stand,tag=kbt.custom_spawn_target,limit=1] at @s run tp @s ~-8 ~ ~-8
execute if score #cs_type kbt.settings matches 0 unless data storage kbt:custom_spawns active{bridge_z_shift:1b} as @e[type=minecraft:armor_stand,tag=kbt.custom_spawn_target,limit=1] at @s run tp @s ~ ~ ~-1
execute if score #cs_type kbt.settings matches 0 unless data storage kbt:custom_spawns active{bridge_x_shift:1b} as @e[type=minecraft:armor_stand,tag=kbt.custom_spawn_target,limit=1] at @s run tp @s ~-1 ~ ~
execute if score #cs_type kbt.settings matches 3 unless data storage kbt:custom_spawns active{stables_shift:1b} as @e[type=minecraft:armor_stand,tag=kbt.custom_spawn_target,limit=1] at @s run tp @s ~-1 ~ ~-1
execute if score #cs_type kbt.settings matches 1 unless data storage kbt:custom_spawns active{treasure_shift:1b} as @e[type=minecraft:armor_stand,tag=kbt.custom_spawn_target,limit=1] at @s run tp @s ~-1 ~ ~
execute if score #arena_pad kbt.settings matches 1 as @e[type=minecraft:armor_stand,tag=kbt.custom_spawn_target,limit=1] at @s run tp @s ~1024 ~ ~
execute if score #arena_pad kbt.settings matches 2 as @e[type=minecraft:armor_stand,tag=kbt.custom_spawn_target,limit=1] at @s run tp @s ~512 ~ ~
execute at @e[type=minecraft:armor_stand,tag=kbt.custom_spawn_target,limit=1] run tp @a[tag=kbt.start_player] ~ ~ ~ ~ ~
kill @e[type=minecraft:armor_stand,tag=kbt.custom_spawn_target]

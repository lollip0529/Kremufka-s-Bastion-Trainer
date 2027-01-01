# Leave ten blocks for use-item reach, the placement offset and player hitbox.
scoreboard players set #buried_inside kbt.settings 0
execute if score #arena_built_type kbt.settings matches 0 if score #arena_built_shift kbt.settings matches 3 positioned ~970 128 ~985 if entity @s[dx=35,dy=55,dz=43] run scoreboard players set #buried_inside kbt.settings 1
execute if score #arena_built_type kbt.settings matches 0 if score #arena_built_shift kbt.settings matches 2 positioned ~971 128 ~985 if entity @s[dx=35,dy=55,dz=43] run scoreboard players set #buried_inside kbt.settings 1
execute if score #arena_built_type kbt.settings matches 0 if score #arena_built_shift kbt.settings matches 1 positioned ~971 128 ~986 if entity @s[dx=35,dy=55,dz=43] run scoreboard players set #buried_inside kbt.settings 1
execute if score #arena_built_type kbt.settings matches 0 if score #arena_built_shift kbt.settings matches 0 positioned ~979 128 ~994 if entity @s[dx=35,dy=55,dz=43] run scoreboard players set #buried_inside kbt.settings 1
execute if score #arena_built_type kbt.settings matches 1 if score #arena_built_shift kbt.settings matches 4 positioned ~999 128 ~964 if entity @s[dx=19,dy=64,dz=55] run scoreboard players set #buried_inside kbt.settings 1
execute if score #arena_built_type kbt.settings matches 1 if score #arena_built_shift kbt.settings matches 1 positioned ~1000 128 ~964 if entity @s[dx=19,dy=64,dz=55] run scoreboard players set #buried_inside kbt.settings 1
execute if score #arena_built_type kbt.settings matches 1 if score #arena_built_shift kbt.settings matches 0 positioned ~1008 128 ~972 if entity @s[dx=19,dy=64,dz=55] run scoreboard players set #buried_inside kbt.settings 1
execute if score #arena_built_type kbt.settings matches 2 positioned ~981 128 ~1002 if entity @s[dx=54,dy=46,dz=37] run scoreboard players set #buried_inside kbt.settings 1
execute if score #arena_built_type kbt.settings matches 3 if score #arena_built_shift kbt.settings matches 3 positioned ~981 128 ~1001 if entity @s[dx=29,dy=46,dz=27] run scoreboard players set #buried_inside kbt.settings 1
execute if score #arena_built_type kbt.settings matches 3 if score #arena_built_shift kbt.settings matches 1 positioned ~982 128 ~1002 if entity @s[dx=29,dy=46,dz=27] run scoreboard players set #buried_inside kbt.settings 1
execute if score #arena_built_type kbt.settings matches 3 if score #arena_built_shift kbt.settings matches 0 positioned ~990 128 ~1010 if entity @s[dx=29,dy=46,dz=27] run scoreboard players set #buried_inside kbt.settings 1
function kbt:arena/buried/track
execute if score #buried_inside kbt.settings matches 0 run scoreboard players set #buried_outside kbt.settings 1

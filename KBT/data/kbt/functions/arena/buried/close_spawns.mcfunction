execute unless score #arena_pad kbt.settings matches 1..2 run data modify storage kbt:buried openings set from storage kbt:buried home
execute if score #arena_pad kbt.settings matches 1 run data modify storage kbt:buried openings set from storage kbt:buried pad
execute if score #arena_pad kbt.settings matches 2 run data modify storage kbt:buried openings set from storage kbt:buried lava
execute unless score #arena_pad kbt.settings matches 1..2 run data remove storage kbt:buried home
execute if score #arena_pad kbt.settings matches 1 run data remove storage kbt:buried pad
execute if score #arena_pad kbt.settings matches 2 run data remove storage kbt:buried lava
summon minecraft:area_effect_cloud ~ 96 1000 {Tags:["kbt.buried_spawn"],Duration:1,Radius:0.0f}
execute as @e[type=minecraft:area_effect_cloud,tag=kbt.buried_spawn,limit=1] run function kbt:arena/buried/close_spawn
execute if data storage kbt:buried openings[0] run scoreboard players set #arena_buried_dirty kbt.settings 1
data remove storage kbt:buried openings

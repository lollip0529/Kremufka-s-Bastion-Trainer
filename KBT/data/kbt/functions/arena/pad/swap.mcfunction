scoreboard players set #west_watch kbt.settings 0
function kbt:arena/mutation/begin
function kbt:fortpie/clear
execute if score #arena_built_floor kbt.settings matches 2 run function kbt:arena/buried/watch_players
execute if entity @a[predicate=kbt:mined_since_arm] unless score #arena_built_floor kbt.settings matches 2 run scoreboard players set #arena_blocks_dirty kbt.settings 1
execute if entity @a[predicate=kbt:mined_since_arm] if score #arena_built_floor kbt.settings matches 2 run scoreboard players set #buried_refill kbt.settings 1
execute if entity @a[scores={kbt.mine436=1..}] run scoreboard players set #arena_floor_dirty kbt.settings 1
execute unless score #arena_pad kbt.settings matches 1..2 if entity @a[gamemode=creative,x=928,y=120,z=928,dx=143,dy=143,dz=143] run function kbt:arena/mark_creative_dirty
execute if score #arena_pad kbt.settings matches 1 if entity @a[gamemode=creative,x=1952,y=120,z=928,dx=143,dy=143,dz=143] run function kbt:arena/mark_creative_dirty
execute if score #arena_pad kbt.settings matches 2 if entity @a[gamemode=creative,x=1440,y=120,z=928,dx=143,dy=143,dz=143] run function kbt:arena/mark_creative_dirty
execute if entity @a[scores={kbt.use_bucket=1..}] run function kbt:arena/mark_bucket
execute if entity @a[scores={kbt.use_lava_bkt=1..}] run function kbt:arena/mark_creative_dirty
execute if entity @a[scores={kbt.use_fcharge=1..}] run scoreboard players set #arena_fire_dirty kbt.settings 1
execute if entity @a[scores={kbt.use_flint=1..}] run scoreboard players set #arena_fire_dirty kbt.settings 1
scoreboard players set @a kbt.use_bucket 0
scoreboard players set @a kbt.use_lava_bkt 0
scoreboard players set @a kbt.use_fcharge 0
scoreboard players set @a kbt.use_flint 0
execute as @a[predicate=kbt:mined_since_arm] run function kbt:practice/movement/mining/reset
execute unless score #arena_pad kbt.settings matches 1..2 run kill @e[x=936,y=128,z=936,dx=127,dy=127,dz=127,type=!player]
execute if score #arena_pad kbt.settings matches 1 run kill @e[x=1960,y=128,z=936,dx=127,dy=127,dz=127,type=!player]
execute if score #arena_pad kbt.settings matches 2 run kill @e[x=1448,y=128,z=936,dx=127,dy=127,dz=127,type=!player]
# Return the current layout to its slot before taking the requested layout out.
execute if score #arena_pad kbt.settings matches 1 run function kbt:arena/pad/swap_buried
execute if score #arena_pad kbt.settings matches 2 run function kbt:arena/pad/swap_lava
execute if score #pad_wanted kbt.settings matches 1 run function kbt:arena/pad/swap_buried
execute if score #pad_wanted kbt.settings matches 2 run function kbt:arena/pad/swap_lava
scoreboard players set #buried_grace kbt.settings 0
scoreboard players operation #arena_pad kbt.settings = #pad_wanted kbt.settings
function kbt:arena/mutation/end

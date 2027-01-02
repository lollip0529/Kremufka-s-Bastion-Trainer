data remove storage kbt:lava prefilled
scoreboard players set #arena_built_type kbt.lavapark -1
scoreboard players set #arena_built_floor kbt.lavapark 1
scoreboard players set #arena_outer_dirty kbt.lavapark 0
scoreboard players set #arena_high_dirty kbt.lavapark 0
scoreboard players set #arena_floor_dirty kbt.lavapark 0
execute unless score #lava_prefilled kbt.settings matches 1 run scoreboard players set #arena_floor_dirty kbt.lavapark 1
scoreboard players set #arena_buried_dirty kbt.lavapark 0
scoreboard players set #arena_blocks_dirty kbt.lavapark 0
scoreboard players set #arena_fire_dirty kbt.lavapark 0
scoreboard players set #buried_refill kbt.lavapark 0

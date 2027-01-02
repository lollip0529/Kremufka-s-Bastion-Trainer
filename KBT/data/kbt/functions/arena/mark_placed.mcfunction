execute if score #arena_built_type kbt.settings matches -2 if score #arena_built_floor kbt.settings matches 0..1 if score #arena_buried_dirty kbt.settings matches 0 if score #open_dirty_type kbt.settings matches 0..3 run scoreboard players operation #arena_built_type kbt.settings = #open_dirty_type kbt.settings
scoreboard players set #open_dirty_type kbt.settings -1
scoreboard players set #placed_bounded kbt.settings 0
# The trigger runs before the stack shrinks. Both hands must rule out an untracked placement.
execute if score #arena_built_floor kbt.settings matches 0..2 if score #arena_built_type kbt.settings matches 0..3 if score #arena_buried_dirty kbt.settings matches 0 if entity @s[gamemode=survival,predicate=kbt:buried_block] run scoreboard players set #placed_bounded kbt.settings 1
execute if score #placed_bounded kbt.settings matches 1 unless predicate kbt:buried_offhand if data entity @s Inventory[{Slot:-106b}] run scoreboard players set #placed_bounded kbt.settings 0
execute if score #placed_bounded kbt.settings matches 1 if score #arena_built_floor kbt.settings matches 0..1 run function kbt:arena/track_open
execute if score #placed_bounded kbt.settings matches 1 if score #arena_built_floor kbt.settings matches 2 run scoreboard players set #buried_refill kbt.settings 1
execute if score #placed_bounded kbt.settings matches 1 if score #arena_built_floor kbt.settings matches 2 run function kbt:arena/buried/watch
execute if score #placed_bounded kbt.settings matches 0 run scoreboard players set #arena_built_type kbt.settings -2
execute if score #placed_bounded kbt.settings matches 0 run scoreboard players set #arena_buried_dirty kbt.settings 1
execute if score #placed_bounded kbt.settings matches 0 run scoreboard players set #arena_blocks_dirty kbt.settings 1
scoreboard players set #arena_fire_dirty kbt.settings 1
scoreboard players set #arena_floor_dirty kbt.settings 1
execute if score #west_watch kbt.settings matches 1..2 run function kbt:arena/west/placed

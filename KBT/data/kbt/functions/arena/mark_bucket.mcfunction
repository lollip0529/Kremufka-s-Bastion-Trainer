scoreboard players set #west_watch kbt.settings 0
scoreboard players set #arena_blocks_dirty kbt.settings 1
# A scooped source can become flowing lava before the next reset.
execute if score #arena_built_floor kbt.settings matches 1 run scoreboard players set #arena_floor_dirty kbt.settings 1

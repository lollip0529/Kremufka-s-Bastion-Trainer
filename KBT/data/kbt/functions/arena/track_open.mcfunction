# Clearing placed supplies must not tear down the existing blackstone walls.
execute unless score #buried_outside kbt.settings matches 1 run scoreboard players set #open_kit_only kbt.settings 1
execute unless predicate kbt:arena_supplies run scoreboard players set #open_kit_only kbt.settings 0
# Keep the old footprint for cleanup, but invalidate the layout on every placement.
scoreboard players operation #open_dirty_type kbt.settings = #arena_built_type kbt.settings
scoreboard players set #arena_built_type kbt.settings -2
scoreboard players set #arena_blocks_dirty kbt.settings 1
function kbt:arena/buried/track
scoreboard players set #buried_outside kbt.settings 1

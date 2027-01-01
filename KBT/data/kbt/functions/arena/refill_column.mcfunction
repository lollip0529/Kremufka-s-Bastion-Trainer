execute if score #arena_built_floor kbt.settings matches 2 run function kbt:arena/buried/refill_touched_y
execute unless score #arena_built_floor kbt.settings matches 2 unless score #open_kit_only kbt.settings matches 1 run function kbt:arena/clear_column
execute unless score #arena_built_floor kbt.settings matches 2 if score #open_kit_only kbt.settings matches 1 run function kbt:arena/clear_supplies

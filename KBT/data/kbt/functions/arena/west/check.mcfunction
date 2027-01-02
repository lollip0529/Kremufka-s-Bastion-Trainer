# The ten-block reach of every recorded placement must end west of the core.
function kbt:arena/west/watch
execute unless score #arena_built_type kbt.settings matches 0 run scoreboard players set #west_watch kbt.settings 0
execute unless score #arena_built_shift kbt.settings matches 3 run scoreboard players set #west_watch kbt.settings 0
execute unless score #arena_built_floor kbt.settings = #run_floor kbt.settings run scoreboard players set #west_watch kbt.settings 0
execute unless score #arena_buried_dirty kbt.settings matches 0 run scoreboard players set #west_watch kbt.settings 0
execute unless score #arena_outer_dirty kbt.settings matches 0 run scoreboard players set #west_watch kbt.settings 0
execute unless score #arena_high_dirty kbt.settings matches 0 run scoreboard players set #west_watch kbt.settings 0
execute unless score #buried_max_x kbt.settings matches 936..971 run scoreboard players set #west_watch kbt.settings 0
execute unless score #run_floor kbt.settings matches 2 unless score #open_kit_only kbt.settings matches 1 run scoreboard players set #west_watch kbt.settings 0
execute unless score #run_floor kbt.settings matches 2 unless score #buried_outside kbt.settings matches 1 run scoreboard players set #west_watch kbt.settings 0
execute if score #run_floor kbt.settings matches 2 unless score #buried_refill kbt.settings matches 1 run scoreboard players set #west_watch kbt.settings 0
execute if score #run_floor kbt.settings matches 2 unless score #arena_blocks_dirty kbt.settings matches 0 run scoreboard players set #west_watch kbt.settings 0
execute unless score current bastion.rng = #bb_br_lo_start bastion.temp run scoreboard players set #west_watch kbt.settings 0
execute if entity @a[scores={kbt.use_bucket=1..}] run scoreboard players set #west_watch kbt.settings 0
execute if entity @a[scores={kbt.use_lava_bkt=1..}] run scoreboard players set #west_watch kbt.settings 0
execute if entity @a[scores={kbt.use_fcharge=1..}] run scoreboard players set #west_watch kbt.settings 0
execute if entity @a[scores={kbt.use_flint=1..}] run scoreboard players set #west_watch kbt.settings 0
execute if entity @a[predicate=kbt:mined_since_arm] run scoreboard players set #west_watch kbt.settings 0
execute store result score #west_ticks kbt.settings run gamerule randomTickSpeed
execute if score #west_watch kbt.settings matches 2 if score #west_ticks kbt.settings matches 0 run scoreboard players set #west_pending kbt.settings 1

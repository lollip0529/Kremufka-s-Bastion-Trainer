execute if score #ss_tile_load kbt.settings matches 0 if score #run_floor kbt.settings matches 2 unless score #ss_fast kbt.settings matches 1 run function kbt:savestate/buried/capture
execute if score #ss_tile_load kbt.settings matches 1 if data storage kbt:savestate current{full:1b,compact_buried:1b} run scoreboard players set #ss_fast kbt.settings 2
execute if score #ss_tile_load kbt.settings matches 1 if score #ss_fast kbt.settings matches 1 run function kbt:savestate/restore_fast
execute if score #ss_fast kbt.settings matches 1 run function kbt:savestate/tiles/fast_a
execute if score #ss_fast kbt.settings matches 2 run function kbt:savestate/buried/transfer
execute unless score #ss_fast kbt.settings matches 1..2 run function kbt:savestate/tiles/a

scoreboard players set #west_watch kbt.settings 0
scoreboard players operation #ss_prev_rf kbt.settings = #run_floor kbt.settings
execute store result score #run_floor kbt.settings run data get storage kbt:savestate current.floor
scoreboard players set #arena_floor_dirty kbt.settings 1
execute if entity @a[gamemode=creative,dx=127,dy=127,dz=127] run scoreboard players set #arena_outer_dirty kbt.settings 1
execute if entity @a[gamemode=creative,dx=127,dy=127,dz=127] run scoreboard players set #arena_high_dirty kbt.settings 1
execute if entity @a[scores={kbt.use_lava_bkt=1..}] run scoreboard players set #arena_outer_dirty kbt.settings 1
execute if entity @a[scores={kbt.use_lava_bkt=1..}] run scoreboard players set #arena_high_dirty kbt.settings 1
function kbt:arena/floor
scoreboard players operation #run_floor kbt.settings = #ss_prev_rf kbt.settings
execute unless score #arena_outer_dirty kbt.settings matches 0 run function kbt:arena/reset_outer
execute unless score #arena_high_dirty kbt.settings matches 0 run function kbt:arena/reset_high
execute unless score #arena_fire_dirty kbt.settings matches 0 run fill ~ ~1 ~ ~127 ~1 ~127 air replace #kbt:arena/fire

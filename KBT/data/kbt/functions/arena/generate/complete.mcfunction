scoreboard players set #bb_inplace kbt.settings 0
scoreboard players set #bb_clean kbt.settings 0
scoreboard players set #bb_clean_fixed kbt.settings 0
scoreboard players set #bb_buried_same kbt.settings 0
execute if score #gen_target kbt.settings matches 0 run scoreboard players operation bridge_lava_fix bastion.settings = #bridge_lava kbt.settings
function kbt:arena/seed_chests
execute if score #gen_target kbt.settings matches 1 if score #t_spawner kbt.settings matches 1 run function kbt:arena/generate/remove_spawner
function kbt:arena/floor
execute if score #gen_target kbt.settings matches 2 run function kbt:arena/generate/housing_lava
function kbt:debug/initialize
scoreboard players operation #arena_type kbt.settings = #gen_target kbt.settings
scoreboard players operation #arena_built_type kbt.settings = #gen_target kbt.settings
execute if score #gen_target kbt.settings matches 2 run scoreboard players operation #arena_housing_lava kbt.settings = #run_housing_lava kbt.settings
scoreboard players operation #arena_built_shift kbt.settings = #gen_shift kbt.settings
scoreboard players operation #arena_built_floor kbt.settings = #run_floor kbt.settings
execute if score #natural_mobs kbt.settings matches 1 run scoreboard players set #arena_built_type kbt.settings -2
execute if score #natural_mobs kbt.settings matches 1 run scoreboard players set #arena_buried_dirty kbt.settings 1
scoreboard players set #arena_ready kbt.settings 1
execute if score #gen_target kbt.settings matches 0 run scoreboard players operation #lava_requested_shift kbt.settings = #gen_shift kbt.settings
execute if score #gen_target kbt.settings matches 0 if score bridge_lava_fix bastion.settings matches 1 run function kbt:arena/lava_fix/schedule
execute if score #gp_generation kbt.settings matches 1 if score #gp_loading kbt.settings matches 2 if score #gen_target kbt.settings matches 0 if score #gen_shift kbt.settings matches 3 if score #natural_mobs kbt.settings matches 0 if score #bridge_lava kbt.settings matches 0 if score #lava_stage kbt.settings matches 0 if score #blaze kbt.settings matches 1 if score #fake_warp kbt.settings matches 0 run scoreboard players set #west_watch kbt.settings 1
scoreboard players set #gen_target kbt.settings -1

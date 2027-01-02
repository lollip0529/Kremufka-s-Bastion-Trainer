# X is the active arena center. Keep recipe capture ahead of every builder RNG draw.
execute if score #arena_built_type kbt.settings matches -2 if score #arena_built_floor kbt.settings matches 0..1 if score #arena_buried_dirty kbt.settings matches 0 if score #open_dirty_type kbt.settings matches 0..3 run scoreboard players operation #arena_built_type kbt.settings = #open_dirty_type kbt.settings
scoreboard players set #open_dirty_type kbt.settings -1
# A missing or inverted edit range cannot identify every block to repair.
execute if score #buried_outside kbt.settings matches 0..1 unless score #buried_min_x kbt.settings <= #buried_max_x kbt.settings run function kbt:arena/invalidate
execute if score #buried_outside kbt.settings matches 0..1 unless score #buried_min_y kbt.settings <= #buried_max_y kbt.settings run function kbt:arena/invalidate
execute if score #buried_outside kbt.settings matches 0..1 unless score #buried_min_z kbt.settings <= #buried_max_z kbt.settings run function kbt:arena/invalidate
# Only the Bridge core can be reused after a western placement. The entrance still needs its full reset.
scoreboard players set #west_used kbt.settings 0
scoreboard players set #west_pending kbt.settings 0
execute if score #west_watch kbt.settings matches 2 if score #gp_replay kbt.settings matches 1 if score #gp_generation kbt.settings matches 1 if score #gp_loading kbt.settings matches 2 if score #gen_target kbt.settings matches 0 if score #gen_shift kbt.settings matches 3 if score #natural_mobs kbt.settings matches 0 if score #bridge_lava kbt.settings matches 0 if score #lava_stage kbt.settings matches 0 if score #blaze kbt.settings matches 1 if score #fake_warp kbt.settings matches 0 run function kbt:arena/west/check
scoreboard players set #west_watch kbt.settings 0
# Drain the old Housing layout with the same bounds as a type change.
execute if score #gen_target kbt.settings matches 2 if score #arena_built_type kbt.settings matches 2 if score #arena_housing_lava kbt.settings matches 1 if score #run_housing_lava kbt.settings matches 0 run scoreboard players set #arena_built_shift kbt.settings -1
execute unless score #run_floor kbt.settings matches 2 run function kbt:arena/reset_for_gen
execute if score #run_floor kbt.settings matches 2 run function kbt:arena/buried/prepare
execute if score #west_pending kbt.settings matches 1 if score #run_floor kbt.settings matches 0..1 if score #bb_inplace kbt.settings matches 1 if score #bb_clean kbt.settings matches 0 if score #bb_clean_fixed kbt.settings matches 0 run scoreboard players set #west_used kbt.settings 1
execute if score #west_used kbt.settings matches 1 run scoreboard players set #bb_clean_fixed kbt.settings 1
function kbt:settings/apply
execute if score #gen_target kbt.settings matches 3 run function kbt:arena/generate/stables_settings
execute if score #gen_target kbt.settings matches 0 run scoreboard players set bastion_type bastion.temp 1
execute if score #gen_target kbt.settings matches 1 run scoreboard players set bastion_type bastion.temp 3
execute if score #gen_target kbt.settings matches 2 run scoreboard players set bastion_type bastion.temp 4
execute if score #gen_target kbt.settings matches 3 run scoreboard players set bastion_type bastion.temp 2
scoreboard players set bastion_rotation bastion.temp 1
function kbt:share/recipe/capture
execute if score #gen_target kbt.settings matches 0 run scoreboard players set bridge_lava_fix bastion.settings 0
scoreboard players set #gen_precleaned kbt.settings 1
execute unless score #gen_target kbt.settings matches 1..2 if score #gen_shift kbt.settings matches 3 positioned ~-9 130 991 run function bastionbuilder:generate
execute if score #gen_target kbt.settings matches 0 if score #gen_shift kbt.settings matches 2 positioned ~-8 130 991 run function bastionbuilder:generate
execute unless score #gen_target kbt.settings matches 1..2 if score #gen_shift kbt.settings matches 1 positioned ~-8 130 992 run function bastionbuilder:generate
execute unless score #gen_target kbt.settings matches 1..2 if score #gen_shift kbt.settings matches 0 positioned ~ 130 1000 run function bastionbuilder:generate
execute if score #gen_target kbt.settings matches 1 if score #gen_shift kbt.settings matches 4 positioned ~-9 132 992 run function bastionbuilder:generate
execute if score #gen_target kbt.settings matches 1 if score #gen_shift kbt.settings matches 1 positioned ~-8 132 992 run function bastionbuilder:generate
execute if score #gen_target kbt.settings matches 1 if score #gen_shift kbt.settings matches 0 positioned ~ 132 1000 run function bastionbuilder:generate
execute if score #gen_target kbt.settings matches 2 if score #gen_shift kbt.settings matches 1 positioned ~-8 129 992 run function bastionbuilder:generate
execute if score #gen_target kbt.settings matches 2 if score #gen_shift kbt.settings matches 0 positioned ~ 129 1000 run function bastionbuilder:generate
scoreboard players set #gen_precleaned kbt.settings 0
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

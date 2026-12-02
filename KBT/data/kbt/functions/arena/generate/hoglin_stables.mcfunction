function kbt:arena/resolve_terrain
function kbt:arena/generate/select_origin
execute if score #gen_shift kbt.settings matches 1 unless score #arena_legacy_origin kbt.settings matches 2 run scoreboard players set #gen_shift kbt.settings 3
scoreboard players set #gen_target kbt.settings 3
execute unless score #run_floor kbt.settings matches 2 in minecraft:the_nether run function kbt:arena/reset_for_gen
execute if score #run_floor kbt.settings matches 2 in minecraft:the_nether run function kbt:arena/buried/prepare
function kbt:settings/apply
execute if score #gp_generation kbt.settings matches 1 if score #s_good_gap kbt.settings matches 1 run function kbt:practice/stables/guarantee_gap
execute if score #gp_generation kbt.settings matches 1 if score #s_bad_gap kbt.settings matches 1 run function kbt:practice/stables/guarantee_bad_gap
execute if score #gp_generation kbt.settings matches 1 if score #s_triple_chest kbt.settings matches 1 run function kbt:practice/stables/guarantee_ramparts
execute if score #gp_generation kbt.settings matches 1 unless score #s_triple_chest kbt.settings matches 1 if score #s_lantern_chest kbt.settings matches 1 run function kbt:practice/stables/guarantee_ramparts
execute if score #gp_generation kbt.settings matches 1 unless score #s_triple_chest kbt.settings matches 1 unless score #s_lantern_chest kbt.settings matches 1 if score #s_single_chest kbt.settings matches 1 run function kbt:practice/stables/guarantee_ramparts
scoreboard players set bastion_type bastion.temp 2
scoreboard players set bastion_rotation bastion.temp 1
function kbt:share/recipe/capture
scoreboard players set #gen_precleaned kbt.settings 1
execute if score #gen_shift kbt.settings matches 3 in minecraft:the_nether positioned 991 130 991 run function bastionbuilder:generate
execute if score #gen_shift kbt.settings matches 1 in minecraft:the_nether positioned 992 130 992 run function bastionbuilder:generate
execute if score #gen_shift kbt.settings matches 0 in minecraft:the_nether positioned 1000 130 1000 run function bastionbuilder:generate
scoreboard players set #gen_precleaned kbt.settings 0
scoreboard players set #bb_inplace kbt.settings 0
scoreboard players set #bb_clean kbt.settings 0
scoreboard players set #bb_clean_fixed kbt.settings 0
scoreboard players set #bb_buried_same kbt.settings 0
execute in minecraft:the_nether run function kbt:arena/seed_chests
execute in minecraft:the_nether run function kbt:arena/floor
execute in minecraft:the_nether run function kbt:debug/initialize
scoreboard players set #arena_type kbt.settings 3
scoreboard players set #arena_built_type kbt.settings 3
scoreboard players operation #arena_built_shift kbt.settings = #gen_shift kbt.settings
scoreboard players operation #arena_built_floor kbt.settings = #run_floor kbt.settings
execute if score #natural_mobs kbt.settings matches 1 run scoreboard players set #arena_built_type kbt.settings -2
execute if score #natural_mobs kbt.settings matches 1 run scoreboard players set #arena_buried_dirty kbt.settings 1
scoreboard players set #arena_ready kbt.settings 1

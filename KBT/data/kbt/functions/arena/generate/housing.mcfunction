function kbt:arena/resolve_terrain
function kbt:arena/resolve_housing_lava
function kbt:arena/generate/select_origin
scoreboard players set #gen_target kbt.settings 2
execute if score #arena_built_type kbt.settings matches 2 unless score #arena_housing_lava kbt.settings = #run_housing_lava kbt.settings run function kbt:arena/invalidate
execute unless score #run_floor kbt.settings matches 2 in minecraft:the_nether run function kbt:arena/reset_for_gen
execute if score #run_floor kbt.settings matches 2 in minecraft:the_nether run function kbt:arena/buried/prepare
function kbt:settings/apply
scoreboard players set bastion_type bastion.temp 4
scoreboard players set bastion_rotation bastion.temp 1
function kbt:share/recipe/capture
scoreboard players set #gen_precleaned kbt.settings 1
execute if score #gen_shift kbt.settings matches 1 in minecraft:the_nether positioned 992 129 992 run function bastionbuilder:generate
execute if score #gen_shift kbt.settings matches 0 in minecraft:the_nether positioned 1000 129 1000 run function bastionbuilder:generate
scoreboard players set #gen_precleaned kbt.settings 0
scoreboard players set #bb_inplace kbt.settings 0
scoreboard players set #bb_clean kbt.settings 0
scoreboard players set #bb_clean_fixed kbt.settings 0
scoreboard players set #bb_buried_same kbt.settings 0
execute in minecraft:the_nether run function kbt:arena/seed_chests
execute in minecraft:the_nether run function kbt:arena/floor
execute in minecraft:the_nether if block 989 165 1011 minecraft:lava run setblock 989 165 1011 minecraft:air
execute if score #run_housing_lava kbt.settings matches 1 in minecraft:the_nether run setblock 986 174 1017 minecraft:lava[level=0]
execute if score #run_housing_lava kbt.settings matches 0 in minecraft:the_nether if block 986 174 1017 minecraft:lava run setblock 986 174 1017 minecraft:air
execute in minecraft:the_nether run function kbt:debug/initialize
scoreboard players set #arena_type kbt.settings 2
scoreboard players set #arena_built_type kbt.settings 2
scoreboard players operation #arena_housing_lava kbt.settings = #run_housing_lava kbt.settings
scoreboard players operation #arena_built_shift kbt.settings = #gen_shift kbt.settings
scoreboard players operation #arena_built_floor kbt.settings = #run_floor kbt.settings
execute if score #natural_mobs kbt.settings matches 1 run scoreboard players set #arena_built_type kbt.settings -2
execute if score #natural_mobs kbt.settings matches 1 run scoreboard players set #arena_buried_dirty kbt.settings 1
scoreboard players set #arena_ready kbt.settings 1

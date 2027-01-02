# On a clean switch at default origins, skip cells every incoming layout overwrites.
scoreboard players set #switch_cut kbt.settings 0
execute if score #buried_refill kbt.settings matches 0 if score #arena_fire_dirty kbt.settings matches 0 unless score #arena_built_type kbt.settings = #gen_target kbt.settings if score #gen_target kbt.settings matches 0 if score #gen_shift kbt.settings matches 3 run scoreboard players set #switch_cut kbt.settings 1
execute if score #buried_refill kbt.settings matches 0 if score #arena_fire_dirty kbt.settings matches 0 unless score #arena_built_type kbt.settings = #gen_target kbt.settings if score #gen_target kbt.settings matches 1 if score #gen_shift kbt.settings matches 4 run scoreboard players set #switch_cut kbt.settings 1
execute if score #buried_refill kbt.settings matches 0 if score #arena_fire_dirty kbt.settings matches 0 unless score #arena_built_type kbt.settings = #gen_target kbt.settings if score #gen_target kbt.settings matches 2 if score #gen_shift kbt.settings matches 1 run scoreboard players set #switch_cut kbt.settings 1
execute if score #buried_refill kbt.settings matches 0 if score #arena_fire_dirty kbt.settings matches 0 unless score #arena_built_type kbt.settings = #gen_target kbt.settings if score #gen_target kbt.settings matches 3 if score #gen_shift kbt.settings matches 3 run scoreboard players set #switch_cut kbt.settings 1
execute if score #arena_built_type kbt.settings matches 0 unless score #arena_built_shift kbt.settings matches 3 run scoreboard players set #switch_cut kbt.settings 0
execute if score #arena_built_type kbt.settings matches 0 if score #switch_cut kbt.settings matches 0 run function kbt:arena/buried/refill_type_0
execute if score #arena_built_type kbt.settings matches 0 if score #switch_cut kbt.settings matches 1 if score #gen_target kbt.settings matches 1 run function kbt:arena/buried/switch/0_1
execute if score #arena_built_type kbt.settings matches 0 if score #switch_cut kbt.settings matches 1 if score #gen_target kbt.settings matches 2 run function kbt:arena/buried/switch/0_2
execute if score #arena_built_type kbt.settings matches 0 if score #switch_cut kbt.settings matches 1 if score #gen_target kbt.settings matches 3 run function kbt:arena/buried/switch/0_3
execute if score #arena_built_type kbt.settings matches 1 unless score #arena_built_shift kbt.settings matches 4 run scoreboard players set #switch_cut kbt.settings 0
execute if score #arena_built_type kbt.settings matches 1 if score #switch_cut kbt.settings matches 0 run function kbt:arena/buried/refill_type_1
execute if score #arena_built_type kbt.settings matches 1 if score #switch_cut kbt.settings matches 1 if score #gen_target kbt.settings matches 0 run function kbt:arena/buried/switch/1_0
execute if score #arena_built_type kbt.settings matches 1 if score #switch_cut kbt.settings matches 1 if score #gen_target kbt.settings matches 2 run function kbt:arena/buried/switch/1_2
execute if score #arena_built_type kbt.settings matches 1 if score #switch_cut kbt.settings matches 1 if score #gen_target kbt.settings matches 3 run function kbt:arena/buried/switch/1_3
execute if score #arena_built_type kbt.settings matches 2 unless score #arena_built_shift kbt.settings matches 1 run scoreboard players set #switch_cut kbt.settings 0
execute if score #arena_built_type kbt.settings matches 2 if score #switch_cut kbt.settings matches 0 run function kbt:arena/buried/refill_type_2
execute if score #arena_built_type kbt.settings matches 2 if score #switch_cut kbt.settings matches 1 if score #gen_target kbt.settings matches 0 run function kbt:arena/buried/switch/2_0
execute if score #arena_built_type kbt.settings matches 2 if score #switch_cut kbt.settings matches 1 if score #gen_target kbt.settings matches 1 run function kbt:arena/buried/switch/2_1
execute if score #arena_built_type kbt.settings matches 2 if score #switch_cut kbt.settings matches 1 if score #gen_target kbt.settings matches 3 run function kbt:arena/buried/switch/2_3
execute if score #arena_built_type kbt.settings matches 3 unless score #arena_built_shift kbt.settings matches 3 run scoreboard players set #switch_cut kbt.settings 0
execute if score #arena_built_type kbt.settings matches 3 if score #switch_cut kbt.settings matches 0 run function kbt:arena/buried/refill_type_3
execute if score #arena_built_type kbt.settings matches 3 if score #switch_cut kbt.settings matches 1 if score #gen_target kbt.settings matches 0 run function kbt:arena/buried/switch/3_0
execute if score #arena_built_type kbt.settings matches 3 if score #switch_cut kbt.settings matches 1 if score #gen_target kbt.settings matches 1 run function kbt:arena/buried/switch/3_1
execute if score #arena_built_type kbt.settings matches 3 if score #switch_cut kbt.settings matches 1 if score #gen_target kbt.settings matches 2 run function kbt:arena/buried/switch/3_2

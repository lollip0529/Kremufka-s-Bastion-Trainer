# The dirty builder and its same-type refills replace all cells outside these boxes in the repair volume.
execute if score #west_pending kbt.settings matches 1 if score #gen_target kbt.settings matches 0 if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 0 if score #bb_clean_fixed kbt.settings matches 0 if score #fix_inside kbt.settings matches 1 if score #fix_max_x kbt.settings matches ..-20 run scoreboard players set #west_used kbt.settings 1
execute if score #gen_target kbt.settings matches 0 run function kbt:arena/buried/repair_same_0
execute if score #gen_target kbt.settings matches 1 run function kbt:arena/buried/repair_same_1
execute if score #gen_target kbt.settings matches 2 run function kbt:arena/buried/repair_same_2
execute if score #gen_target kbt.settings matches 3 run function kbt:arena/buried/repair_same_3

# The dirty builder and its same-type refills replace all cells outside these boxes in the repair volume.
execute if score #gen_target kbt.settings matches 0 run function kbt:arena/buried/repair_same_0
execute if score #gen_target kbt.settings matches 1 run function kbt:arena/buried/repair_same_1
execute if score #gen_target kbt.settings matches 2 run function kbt:arena/buried/repair_same_2
execute if score #gen_target kbt.settings matches 3 run function kbt:arena/buried/repair_same_3

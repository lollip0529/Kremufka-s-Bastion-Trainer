execute if score #gen_shift kbt.settings matches 3 positioned ~-9 0 991 run function kbt:arena/buried/refill_same_0_relative
execute if score #gen_shift kbt.settings matches 2 positioned ~-8 0 991 run function kbt:arena/buried/refill_same_0_relative
execute if score #gen_shift kbt.settings matches 1 positioned ~-8 0 992 run function kbt:arena/buried/refill_same_0_relative
execute unless score #gen_shift kbt.settings matches 1..3 positioned ~ 0 1000 run function kbt:arena/buried/refill_same_0_relative

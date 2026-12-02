execute if score #arena_built_shift kbt.settings matches 3 positioned 991 0 991 run function kbt:arena/buried/refill_type_0_relative
execute if score #arena_built_shift kbt.settings matches 2 positioned 992 0 991 run function kbt:arena/buried/refill_type_0_relative
execute if score #arena_built_shift kbt.settings matches 1 positioned 992 0 992 run function kbt:arena/buried/refill_type_0_relative
execute unless score #arena_built_shift kbt.settings matches 1..3 positioned 1000 0 1000 run function kbt:arena/buried/refill_type_0_relative

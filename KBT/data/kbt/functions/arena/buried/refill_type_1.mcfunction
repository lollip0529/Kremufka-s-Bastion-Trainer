execute if score #arena_built_shift kbt.settings matches 4 positioned ~-9 0 992 run function kbt:arena/buried/refill_type_1_relative
execute if score #arena_built_shift kbt.settings matches 1 positioned ~-8 0 992 run function kbt:arena/buried/refill_type_1_relative
execute unless score #arena_built_shift kbt.settings matches 1..4 positioned ~ 0 1000 run function kbt:arena/buried/refill_type_1_relative

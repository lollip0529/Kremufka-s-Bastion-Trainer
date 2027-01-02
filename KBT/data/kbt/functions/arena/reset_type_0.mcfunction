# Keep the slice order. Merging Bridge fills changes lava flow after 40 ticks.
execute if score #arena_built_shift kbt.settings matches 3 positioned ~-9 0 991 run function kbt:arena/reset_type_0_relative
execute if score #arena_built_shift kbt.settings matches 2 positioned ~-8 0 991 run function kbt:arena/reset_type_0_relative
execute if score #arena_built_shift kbt.settings matches 1 positioned ~-8 0 992 run function kbt:arena/reset_type_0_relative
execute unless score #arena_built_shift kbt.settings matches 1..3 positioned ~ 0 1000 run function kbt:arena/reset_type_0_relative

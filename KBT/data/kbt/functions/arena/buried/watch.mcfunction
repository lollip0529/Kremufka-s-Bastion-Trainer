# Wrong-tool breaks don't count toward minecraft.mined.
execute unless score #buried_refill kbt.settings matches 1 unless predicate kbt:buried_pickaxe run function kbt:arena/buried/watch_hand
execute unless score #arena_pad kbt.settings matches 1..2 positioned 0.0 0 0.0 run function kbt:arena/buried/check_bounds
execute if score #arena_pad kbt.settings matches 1 positioned 1024.0 0 0.0 run function kbt:arena/buried/check_bounds
execute if score #arena_pad kbt.settings matches 2 positioned 512.0 0 0.0 run function kbt:arena/buried/check_bounds

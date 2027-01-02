# Cover player reach, clipped to the active arena.
execute unless score #arena_pad kbt.settings matches 1..2 positioned 936 128 936 run function kbt:arena/buried/refill_touched_x
execute if score #arena_pad kbt.settings matches 1 positioned 1960 128 936 run function kbt:arena/buried/refill_touched_x
execute if score #arena_pad kbt.settings matches 2 positioned 1448 128 936 run function kbt:arena/buried/refill_touched_x

fill ~-64 128 936 ~63 128 936 minecraft:netherrack replace #kbt:arena/not_netherrack
fill ~-64 128 1063 ~63 128 1063 minecraft:netherrack replace #kbt:arena/not_netherrack
fill ~-64 128 937 ~-64 128 1062 minecraft:netherrack replace #kbt:arena/not_netherrack
fill ~63 128 937 ~63 128 1062 minecraft:netherrack replace #kbt:arena/not_netherrack
execute if score #arena_floor_dirty kbt.settings matches -1 run fill ~-63 128 937 ~62 128 1062 minecraft:lava[level=0] replace #kbt:arena/not_lava
execute unless score #arena_floor_dirty kbt.settings matches -1 run fill ~-63 128 937 ~62 128 1062 minecraft:lava[level=0]
scoreboard players set #arena_floor_dirty kbt.settings 0

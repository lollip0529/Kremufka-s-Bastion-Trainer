# At radius 64 the 7 by 8 footprint can cross the east or south edge, never both.
execute if score #fort_x kbt.settings matches ..1057 if score #fort_z kbt.settings matches ..1056 run fill ~ ~ ~ ~6 ~5 ~7 minecraft:netherrack replace #kbt:arena/not_netherrack
execute if score #fort_x kbt.settings matches 1058.. run fill ~ ~ ~ ~6 ~5 ~7 minecraft:air replace #kbt:arena/not_air
execute if score #fort_x kbt.settings matches 1063 run fill ~ ~ ~ ~0 ~5 ~7 minecraft:netherrack
execute if score #fort_x kbt.settings matches 1062 run fill ~ ~ ~ ~1 ~5 ~7 minecraft:netherrack
execute if score #fort_x kbt.settings matches 1061 run fill ~ ~ ~ ~2 ~5 ~7 minecraft:netherrack
execute if score #fort_x kbt.settings matches 1060 run fill ~ ~ ~ ~3 ~5 ~7 minecraft:netherrack
execute if score #fort_x kbt.settings matches 1059 run fill ~ ~ ~ ~4 ~5 ~7 minecraft:netherrack
execute if score #fort_x kbt.settings matches 1058 run fill ~ ~ ~ ~5 ~5 ~7 minecraft:netherrack
execute if score #fort_z kbt.settings matches 1057.. run fill ~ ~ ~ ~6 ~5 ~7 minecraft:air replace #kbt:arena/not_air
execute if score #fort_z kbt.settings matches 1063 run fill ~ ~ ~ ~6 ~5 ~0 minecraft:netherrack
execute if score #fort_z kbt.settings matches 1062 run fill ~ ~ ~ ~6 ~5 ~1 minecraft:netherrack
execute if score #fort_z kbt.settings matches 1061 run fill ~ ~ ~ ~6 ~5 ~2 minecraft:netherrack
execute if score #fort_z kbt.settings matches 1060 run fill ~ ~ ~ ~6 ~5 ~3 minecraft:netherrack
execute if score #fort_z kbt.settings matches 1059 run fill ~ ~ ~ ~6 ~5 ~4 minecraft:netherrack
execute if score #fort_z kbt.settings matches 1058 run fill ~ ~ ~ ~6 ~5 ~5 minecraft:netherrack
execute if score #fort_z kbt.settings matches 1057 run fill ~ ~ ~ ~6 ~5 ~6 minecraft:netherrack

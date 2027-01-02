# The three gaps under the upper pool start as netherrack when buried.
execute unless score #run_floor kbt.settings matches 2 run fill ~23 ~25 ~-2 ~23 ~25 ~-1 air replace minecraft:lava
execute unless score #run_floor kbt.settings matches 2 run fill ~24 ~25 ~-1 ~24 ~25 ~-1 air replace minecraft:lava
# Each rotation of mid wall 2 has two shallow flows that deepen after a fluid tick.
execute if block ~5 ~18 ~17 lava[level=1] run setblock ~5 ~18 ~17 lava[level=2]
execute if block ~5 ~21 ~19 lava[level=1] run setblock ~5 ~21 ~19 lava[level=2]
execute if block ~20 ~18 ~5 lava[level=1] run setblock ~20 ~18 ~5 lava[level=2]
execute if block ~18 ~21 ~5 lava[level=1] run setblock ~18 ~21 ~5 lava[level=2]
execute if block ~32 ~18 ~20 lava[level=1] run setblock ~32 ~18 ~20 lava[level=2]
execute if block ~32 ~21 ~18 lava[level=1] run setblock ~32 ~21 ~18 lava[level=2]
execute if block ~17 ~18 ~32 lava[level=1] run setblock ~17 ~18 ~32 lava[level=2]
execute if block ~19 ~21 ~32 lava[level=1] run setblock ~19 ~21 ~32 lava[level=2]
fill ~2 ~16 ~13 ~6 ~16 ~24 air replace minecraft:lava
fill ~2 ~17 ~22 ~32 ~20 ~31 air replace minecraft:lava
fill ~2 ~18 ~21 ~6 ~20 ~32 air replace minecraft:lava
fill ~3 ~19 ~19 ~4 ~19 ~20 air replace minecraft:lava
fill ~4 ~16 ~9 ~4 ~19 ~11 air replace minecraft:lava
fill ~4 ~16 ~12 ~4 ~16 ~12 air replace minecraft:lava
fill ~4 ~16 ~25 ~12 ~16 ~33 air replace minecraft:lava
fill ~5 ~16 ~8 ~6 ~35 ~16 air replace minecraft:lava
fill ~6 ~19 ~20 ~6 ~19 ~20 air replace minecraft:lava
fill ~6 ~20 ~18 ~6 ~38 ~20 air replace minecraft:lava
fill ~7 ~3 ~10 ~30 ~5 ~30 air replace minecraft:lava
fill ~7 ~6 ~17 ~30 ~10 ~20 air replace minecraft:lava
fill ~7 ~6 ~21 ~20 ~10 ~30 air replace minecraft:lava
fill ~7 ~16 ~8 ~7 ~20 ~8 air replace minecraft:lava
fill ~7 ~18 ~32 ~16 ~20 ~32 air replace minecraft:lava
fill ~8 ~6 ~2 ~9 ~16 ~6 air replace minecraft:lava
fill ~9 ~3 ~7 ~28 ~5 ~9 air replace minecraft:lava
fill ~10 ~7 ~2 ~30 ~10 ~16 air replace minecraft:lava
fill ~10 ~11 ~2 ~30 ~14 ~8 air replace minecraft:lava
fill ~10 ~16 ~4 ~32 ~16 ~8 air replace minecraft:lava
fill ~12 ~6 ~2 ~17 ~6 ~16 air replace minecraft:lava
fill ~13 ~16 ~2 ~16 ~19 ~5 air replace minecraft:lava
fill ~13 ~16 ~29 ~32 ~16 ~34 air replace minecraft:lava
fill ~13 ~16 ~35 ~24 ~18 ~35 air replace minecraft:lava
fill ~14 ~11 ~9 ~30 ~13 ~11 air replace minecraft:lava
fill ~15 ~17 ~32 ~15 ~17 ~32 air replace minecraft:lava
fill ~15 ~35 ~31 ~20 ~38 ~31 air replace minecraft:lava
fill ~17 ~19 ~3 ~18 ~19 ~4 air replace minecraft:lava
fill ~17 ~19 ~6 ~30 ~20 ~8 air replace minecraft:lava
fill ~18 ~15 ~7 ~18 ~17 ~8 air replace minecraft:lava
fill ~19 ~19 ~34 ~21 ~19 ~34 air replace minecraft:lava
fill ~20 ~15 ~7 ~20 ~18 ~8 air replace minecraft:lava
fill ~20 ~19 ~33 ~21 ~19 ~33 air replace minecraft:lava
fill ~21 ~6 ~7 ~22 ~18 ~34 air replace minecraft:lava
fill ~21 ~20 ~5 ~22 ~20 ~5 air replace minecraft:lava
fill ~22 ~16 ~2 ~23 ~19 ~7 air replace minecraft:lava
fill ~22 ~17 ~32 ~23 ~19 ~34 air replace minecraft:lava
fill ~24 ~16 ~2 ~24 ~16 ~3 air replace minecraft:lava
fill ~30 ~6 ~15 ~30 ~6 ~16 air replace minecraft:lava
fill ~31 ~16 ~9 ~32 ~18 ~9 air replace minecraft:lava
fill ~31 ~16 ~10 ~33 ~18 ~11 air replace minecraft:lava
fill ~31 ~16 ~13 ~35 ~16 ~25 air replace minecraft:lava
fill ~31 ~16 ~26 ~33 ~16 ~28 air replace minecraft:lava
fill ~31 ~17 ~12 ~35 ~18 ~15 air replace minecraft:lava
fill ~31 ~17 ~15 ~31 ~38 ~22 air replace minecraft:lava
fill ~31 ~19 ~6 ~34 ~20 ~16 air replace minecraft:lava
fill ~32 ~16 ~12 ~33 ~16 ~12 air replace minecraft:lava
fill ~32 ~17 ~16 ~35 ~18 ~16 air replace minecraft:lava
fill ~32 ~20 ~21 ~32 ~20 ~21 air replace minecraft:lava
fill ~33 ~19 ~17 ~34 ~19 ~18 air replace minecraft:lava
execute if score #bb_t_same bastion.temp matches 1 run function bastionbuilder:internal/fast/tr/clear_inner_lava

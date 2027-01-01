# Restore only cells the next lower layout can leave uncovered.
execute if score #bb_buried_same kbt.settings matches 1 run function bastionbuilder:internal/fast/un/buried_shell
execute unless block ~26 ~ ~7 air run setblock ~26 ~ ~7 air
fill ~28 ~ ~15 ~29 ~ ~18 air replace #kbt:arena/not_air
execute unless block ~28 ~ ~40 air run setblock ~28 ~ ~40 air
fill ~30 ~ ~14 ~31 ~ ~19 air replace #kbt:arena/not_air
fill ~32 ~ ~14 ~32 ~ ~20 air replace #kbt:arena/not_air
execute unless block ~33 ~ ~10 air run setblock ~33 ~ ~10 air
fill ~33 ~ ~13 ~33 ~ ~20 air replace #kbt:arena/not_air
execute unless block ~34 ~ ~8 air run setblock ~34 ~ ~8 air
fill ~34 ~ ~10 ~34 ~ ~12 air replace #kbt:arena/not_air
fill ~34 ~ ~15 ~34 ~1 ~20 air replace #kbt:arena/not_air
fill ~35 ~ ~9 ~35 ~ ~12 air replace #kbt:arena/not_air
fill ~35 ~ ~15 ~36 ~ ~15 air replace #kbt:arena/not_air
execute unless block ~35 ~ ~18 air run setblock ~35 ~ ~18 air
fill ~36 ~ ~8 ~36 ~ ~11 air replace #kbt:arena/not_air
fill ~37 ~ ~8 ~38 ~ ~12 air replace #kbt:arena/not_air
execute unless block ~37 ~ ~20 air run setblock ~37 ~ ~20 air
fill ~38 ~ ~15 ~39 ~ ~15 air replace #kbt:arena/not_air
execute unless block ~38 ~ ~18 air run setblock ~38 ~ ~18 air
execute unless block ~39 ~ ~9 air run setblock ~39 ~ ~9 air
fill ~40 ~ ~16 ~41 ~ ~16 air replace #kbt:arena/not_air
execute unless block ~40 ~ ~20 air run setblock ~40 ~ ~20 air
execute unless block ~1 ~1 ~35 air run setblock ~1 ~1 ~35 air
execute unless block ~7 ~1 ~6 air run setblock ~7 ~1 ~6 air
fill ~7 ~1 ~9 ~7 ~1 ~14 air replace #kbt:arena/not_air
fill ~7 ~1 ~35 ~10 ~5 ~39 air replace #kbt:arena/not_air
fill ~8 ~1 ~6 ~8 ~3 ~14 air replace #kbt:arena/not_air
fill ~9 ~1 ~6 ~9 ~4 ~10 air replace #kbt:arena/not_air
fill ~9 ~1 ~15 ~9 ~6 ~26 air replace #kbt:arena/not_air
fill ~10 ~1 ~6 ~10 ~3 ~26 air replace #kbt:arena/not_air
fill ~17 ~1 ~5 ~17 ~1 ~10 air replace #kbt:arena/not_air
fill ~17 ~1 ~17 ~18 ~1 ~23 air replace #kbt:arena/not_air
fill ~17 ~1 ~25 ~18 ~1 ~39 air replace #kbt:arena/not_air
fill ~18 ~1 ~6 ~21 ~1 ~10 air replace #kbt:arena/not_air
fill ~19 ~1 ~17 ~23 ~1 ~18 air replace #kbt:arena/not_air
fill ~19 ~1 ~30 ~19 ~5 ~39 air replace #kbt:arena/not_air
fill ~20 ~1 ~30 ~23 ~1 ~31 air replace #kbt:arena/not_air
fill ~20 ~1 ~34 ~20 ~1 ~35 air replace #kbt:arena/not_air
fill ~20 ~1 ~37 ~20 ~1 ~38 air replace #kbt:arena/not_air
fill ~22 ~1 ~8 ~22 ~1 ~9 air replace #kbt:arena/not_air
fill ~23 ~1 ~6 ~32 ~1 ~7 air replace #kbt:arena/not_air
fill ~25 ~1 ~17 ~29 ~1 ~18 air replace #kbt:arena/not_air
fill ~25 ~1 ~30 ~25 ~1 ~31 air replace #kbt:arena/not_air
fill ~26 ~1 ~30 ~26 ~1 ~32 air replace #kbt:arena/not_air
execute unless block ~26 ~1 ~39 air run setblock ~26 ~1 ~39 air
fill ~27 ~1 ~30 ~27 ~1 ~33 air replace #kbt:arena/not_air
fill ~27 ~1 ~38 ~27 ~1 ~39 air replace #kbt:arena/not_air
fill ~28 ~1 ~30 ~29 ~2 ~39 air replace #kbt:arena/not_air
fill ~30 ~1 ~17 ~32 ~1 ~23 air replace #kbt:arena/not_air
fill ~30 ~1 ~25 ~31 ~1 ~39 air replace #kbt:arena/not_air
fill ~32 ~1 ~29 ~33 ~1 ~29 air replace #kbt:arena/not_air
fill ~32 ~1 ~31 ~33 ~1 ~39 air replace #kbt:arena/not_air
execute unless block ~33 ~1 ~6 air run setblock ~33 ~1 ~6 air
fill ~33 ~1 ~17 ~33 ~1 ~21 air replace #kbt:arena/not_air
fill ~34 ~1 ~6 ~39 ~1 ~7 air replace #kbt:arena/not_air
fill ~34 ~1 ~11 ~37 ~6 ~12 air replace #kbt:arena/not_air
fill ~34 ~1 ~28 ~35 ~1 ~33 air replace #kbt:arena/not_air
fill ~34 ~1 ~38 ~36 ~1 ~39 air replace #kbt:arena/not_air
fill ~35 ~1 ~15 ~35 ~1 ~21 air replace #kbt:arena/not_air
fill ~36 ~1 ~15 ~37 ~1 ~20 air replace #kbt:arena/not_air
execute unless block ~36 ~1 ~29 air run setblock ~36 ~1 ~29 air
fill ~36 ~1 ~31 ~36 ~1 ~33 air replace #kbt:arena/not_air
fill ~37 ~1 ~28 ~38 ~1 ~30 air replace #kbt:arena/not_air
fill ~38 ~1 ~11 ~38 ~1 ~21 air replace #kbt:arena/not_air
execute unless block ~39 ~1 ~11 air run setblock ~39 ~1 ~11 air
fill ~39 ~1 ~17 ~39 ~1 ~22 air replace #kbt:arena/not_air
fill ~39 ~1 ~29 ~39 ~1 ~30 air replace #kbt:arena/not_air
execute unless block ~39 ~1 ~40 air run setblock ~39 ~1 ~40 air
execute unless block ~ ~2 ~36 air run setblock ~ ~2 ~36 air
fill ~7 ~2 ~6 ~7 ~3 ~7 air replace #kbt:arena/not_air
fill ~7 ~2 ~10 ~7 ~2 ~14 air replace #kbt:arena/not_air
fill ~11 ~2 ~5 ~11 ~3 ~5 air replace #kbt:arena/not_air
fill ~15 ~2 ~5 ~16 ~2 ~5 air replace #kbt:arena/not_air
fill ~17 ~2 ~6 ~20 ~2 ~10 air replace #kbt:arena/not_air
fill ~17 ~2 ~17 ~18 ~6 ~39 air replace #kbt:arena/not_air
fill ~19 ~2 ~17 ~29 ~6 ~18 air replace #kbt:arena/not_air
fill ~20 ~2 ~30 ~20 ~3 ~32 air replace #kbt:arena/not_air
fill ~21 ~2 ~7 ~21 ~3 ~8 air replace #kbt:arena/not_air
fill ~21 ~2 ~30 ~25 ~3 ~31 air replace #kbt:arena/not_air
fill ~23 ~2 ~6 ~39 ~2 ~7 air replace #kbt:arena/not_air
fill ~23 ~2 ~33 ~25 ~2 ~33 air replace #kbt:arena/not_air
fill ~26 ~2 ~30 ~26 ~2 ~33 air replace #kbt:arena/not_air
fill ~27 ~2 ~30 ~27 ~2 ~32 air replace #kbt:arena/not_air
fill ~30 ~2 ~17 ~31 ~3 ~39 air replace #kbt:arena/not_air
fill ~32 ~2 ~17 ~32 ~2 ~22 air replace #kbt:arena/not_air
fill ~32 ~2 ~29 ~32 ~3 ~39 air replace #kbt:arena/not_air
fill ~33 ~2 ~17 ~33 ~2 ~20 air replace #kbt:arena/not_air
fill ~33 ~2 ~23 ~33 ~2 ~26 air replace #kbt:arena/not_air
fill ~33 ~2 ~29 ~37 ~3 ~29 air replace #kbt:arena/not_air
fill ~33 ~2 ~31 ~33 ~4 ~39 air replace #kbt:arena/not_air
fill ~34 ~2 ~15 ~34 ~2 ~21 air replace #kbt:arena/not_air
fill ~34 ~2 ~31 ~36 ~3 ~33 air replace #kbt:arena/not_air
fill ~34 ~2 ~38 ~34 ~4 ~39 air replace #kbt:arena/not_air
fill ~35 ~2 ~15 ~37 ~2 ~20 air replace #kbt:arena/not_air
fill ~35 ~2 ~38 ~35 ~2 ~40 air replace #kbt:arena/not_air
fill ~36 ~2 ~38 ~36 ~2 ~41 air replace #kbt:arena/not_air
fill ~37 ~2 ~40 ~37 ~3 ~41 air replace #kbt:arena/not_air
fill ~38 ~2 ~11 ~38 ~3 ~20 air replace #kbt:arena/not_air
fill ~38 ~2 ~29 ~39 ~2 ~30 air replace #kbt:arena/not_air
fill ~38 ~2 ~40 ~38 ~3 ~40 air replace #kbt:arena/not_air
fill ~39 ~2 ~12 ~39 ~2 ~16 air replace #kbt:arena/not_air
fill ~39 ~2 ~18 ~39 ~2 ~20 air replace #kbt:arena/not_air
fill ~41 ~2 ~12 ~41 ~2 ~13 air replace #kbt:arena/not_air
execute unless block ~41 ~2 ~17 air run setblock ~41 ~2 ~17 air
fill ~6 ~3 ~11 ~6 ~5 ~11 air replace #kbt:arena/not_air
fill ~7 ~3 ~9 ~7 ~3 ~14 air replace #kbt:arena/not_air
execute unless block ~13 ~3 ~5 air run setblock ~13 ~3 ~5 air
execute unless block ~16 ~3 ~5 air run setblock ~16 ~3 ~5 air
fill ~17 ~3 ~5 ~18 ~5 ~10 air replace #kbt:arena/not_air
fill ~19 ~3 ~6 ~20 ~3 ~10 air replace #kbt:arena/not_air
fill ~20 ~3 ~39 ~21 ~3 ~39 air replace #kbt:arena/not_air
fill ~22 ~3 ~39 ~22 ~3 ~40 air replace #kbt:arena/not_air
fill ~23 ~3 ~6 ~23 ~3 ~7 air replace #kbt:arena/not_air
fill ~23 ~3 ~39 ~23 ~4 ~39 air replace #kbt:arena/not_air
fill ~24 ~3 ~7 ~27 ~3 ~7 air replace #kbt:arena/not_air
fill ~24 ~3 ~39 ~24 ~3 ~40 air replace #kbt:arena/not_air
execute unless block ~25 ~3 ~39 air run setblock ~25 ~3 ~39 air
fill ~26 ~3 ~30 ~27 ~3 ~32 air replace #kbt:arena/not_air
fill ~28 ~3 ~6 ~39 ~3 ~7 air replace #kbt:arena/not_air
fill ~28 ~3 ~30 ~28 ~3 ~40 air replace #kbt:arena/not_air
fill ~29 ~3 ~30 ~29 ~3 ~39 air replace #kbt:arena/not_air
fill ~32 ~3 ~17 ~32 ~3 ~23 air replace #kbt:arena/not_air
execute unless block ~32 ~3 ~27 air run setblock ~32 ~3 ~27 air
fill ~33 ~3 ~17 ~33 ~3 ~21 air replace #kbt:arena/not_air
fill ~34 ~3 ~15 ~37 ~3 ~20 air replace #kbt:arena/not_air
fill ~35 ~3 ~38 ~36 ~3 ~41 air replace #kbt:arena/not_air
fill ~38 ~3 ~29 ~38 ~3 ~30 air replace #kbt:arena/not_air
fill ~39 ~3 ~14 ~39 ~4 ~20 air replace #kbt:arena/not_air
fill ~39 ~3 ~24 ~39 ~3 ~30 air replace #kbt:arena/not_air
execute unless block ~40 ~3 ~16 air run setblock ~40 ~3 ~16 air
fill ~7 ~4 ~6 ~8 ~4 ~14 air replace #kbt:arena/not_air
fill ~10 ~4 ~5 ~10 ~6 ~26 air replace #kbt:arena/not_air
fill ~11 ~4 ~5 ~12 ~4 ~5 air replace #kbt:arena/not_air
fill ~14 ~4 ~5 ~16 ~4 ~5 air replace #kbt:arena/not_air
fill ~19 ~4 ~5 ~22 ~4 ~5 air replace #kbt:arena/not_air
fill ~19 ~4 ~7 ~20 ~5 ~10 air replace #kbt:arena/not_air
fill ~20 ~4 ~30 ~27 ~4 ~31 air replace #kbt:arena/not_air
execute unless block ~20 ~4 ~37 air run setblock ~20 ~4 ~37 air
execute unless block ~20 ~4 ~39 air run setblock ~20 ~4 ~39 air
fill ~21 ~4 ~10 ~21 ~5 ~10 air replace #kbt:arena/not_air
fill ~21 ~4 ~39 ~22 ~4 ~40 air replace #kbt:arena/not_air
execute unless block ~22 ~4 ~ air run setblock ~22 ~4 ~ air
fill ~22 ~4 ~9 ~22 ~4 ~10 air replace #kbt:arena/not_air
fill ~23 ~4 ~7 ~23 ~5 ~7 air replace #kbt:arena/not_air
fill ~24 ~4 ~6 ~24 ~4 ~7 air replace #kbt:arena/not_air
fill ~24 ~4 ~39 ~25 ~4 ~40 air replace #kbt:arena/not_air
execute unless block ~25 ~4 ~7 air run setblock ~25 ~4 ~7 air
fill ~26 ~4 ~6 ~39 ~4 ~7 air replace #kbt:arena/not_air
fill ~26 ~4 ~38 ~26 ~4 ~40 air replace #kbt:arena/not_air
fill ~27 ~4 ~33 ~27 ~4 ~34 air replace #kbt:arena/not_air
execute unless block ~27 ~4 ~36 air run setblock ~27 ~4 ~36 air
execute unless block ~27 ~4 ~38 air run setblock ~27 ~4 ~38 air
fill ~27 ~4 ~40 ~27 ~5 ~40 air replace #kbt:arena/not_air
fill ~28 ~4 ~30 ~29 ~6 ~40 air replace #kbt:arena/not_air
fill ~30 ~4 ~17 ~31 ~6 ~40 air replace #kbt:arena/not_air
fill ~32 ~4 ~17 ~33 ~4 ~21 air replace #kbt:arena/not_air
fill ~32 ~4 ~29 ~34 ~4 ~29 air replace #kbt:arena/not_air
fill ~32 ~4 ~31 ~32 ~4 ~40 air replace #kbt:arena/not_air
fill ~34 ~4 ~15 ~34 ~5 ~21 air replace #kbt:arena/not_air
fill ~34 ~4 ~31 ~34 ~4 ~33 air replace #kbt:arena/not_air
fill ~35 ~4 ~15 ~35 ~4 ~20 air replace #kbt:arena/not_air
fill ~35 ~4 ~28 ~35 ~4 ~33 air replace #kbt:arena/not_air
fill ~35 ~4 ~38 ~35 ~4 ~40 air replace #kbt:arena/not_air
fill ~36 ~4 ~15 ~36 ~4 ~21 air replace #kbt:arena/not_air
execute unless block ~36 ~4 ~29 air run setblock ~36 ~4 ~29 air
fill ~36 ~4 ~31 ~36 ~4 ~33 air replace #kbt:arena/not_air
fill ~36 ~4 ~38 ~36 ~5 ~39 air replace #kbt:arena/not_air
fill ~37 ~4 ~15 ~37 ~4 ~20 air replace #kbt:arena/not_air
execute unless block ~37 ~4 ~27 air run setblock ~37 ~4 ~27 air
fill ~37 ~4 ~29 ~39 ~4 ~30 air replace #kbt:arena/not_air
fill ~38 ~4 ~11 ~38 ~4 ~22 air replace #kbt:arena/not_air
execute unless block ~39 ~4 ~12 air run setblock ~39 ~4 ~12 air
fill ~39 ~4 ~23 ~39 ~4 ~27 air replace #kbt:arena/not_air
execute unless block ~40 ~4 ~14 air run setblock ~40 ~4 ~14 air
execute unless block ~41 ~4 ~12 air run setblock ~41 ~4 ~12 air
execute unless block ~41 ~4 ~15 air run setblock ~41 ~4 ~15 air
fill ~7 ~5 ~6 ~7 ~5 ~9 air replace #kbt:arena/not_air
fill ~7 ~5 ~11 ~8 ~5 ~14 air replace #kbt:arena/not_air
fill ~8 ~5 ~6 ~8 ~5 ~8 air replace #kbt:arena/not_air
fill ~9 ~5 ~6 ~9 ~5 ~9 air replace #kbt:arena/not_air
fill ~11 ~5 ~5 ~16 ~6 ~5 air replace #kbt:arena/not_air
fill ~19 ~5 ~5 ~20 ~5 ~5 air replace #kbt:arena/not_air
fill ~20 ~5 ~30 ~21 ~6 ~32 air replace #kbt:arena/not_air
fill ~20 ~5 ~39 ~23 ~6 ~40 air replace #kbt:arena/not_air
execute unless block ~22 ~5 ~9 air run setblock ~22 ~5 ~9 air
fill ~22 ~5 ~30 ~27 ~6 ~31 air replace #kbt:arena/not_air
fill ~24 ~5 ~6 ~39 ~5 ~7 air replace #kbt:arena/not_air
fill ~24 ~5 ~39 ~25 ~5 ~39 air replace #kbt:arena/not_air
fill ~26 ~5 ~39 ~26 ~5 ~40 air replace #kbt:arena/not_air
execute unless block ~27 ~5 ~34 air run setblock ~27 ~5 ~34 air
fill ~32 ~5 ~17 ~33 ~5 ~20 air replace #kbt:arena/not_air
execute unless block ~32 ~5 ~27 air run setblock ~32 ~5 ~27 air
fill ~32 ~5 ~29 ~32 ~5 ~40 air replace #kbt:arena/not_air
fill ~33 ~5 ~29 ~37 ~5 ~29 air replace #kbt:arena/not_air
fill ~33 ~5 ~31 ~33 ~6 ~40 air replace #kbt:arena/not_air
fill ~34 ~5 ~31 ~36 ~5 ~33 air replace #kbt:arena/not_air
fill ~34 ~5 ~38 ~35 ~5 ~40 air replace #kbt:arena/not_air
fill ~35 ~5 ~15 ~37 ~5 ~20 air replace #kbt:arena/not_air
fill ~38 ~5 ~11 ~38 ~5 ~21 air replace #kbt:arena/not_air
fill ~38 ~5 ~28 ~38 ~5 ~30 air replace #kbt:arena/not_air
fill ~39 ~5 ~11 ~39 ~5 ~20 air replace #kbt:arena/not_air
fill ~39 ~5 ~23 ~39 ~5 ~30 air replace #kbt:arena/not_air
fill ~40 ~5 ~15 ~40 ~5 ~16 air replace #kbt:arena/not_air
fill ~41 ~5 ~12 ~41 ~5 ~15 air replace #kbt:arena/not_air
fill ~6 ~6 ~10 ~6 ~6 ~11 air replace #kbt:arena/not_air
fill ~6 ~6 ~35 ~6 ~6 ~37 air replace #kbt:arena/not_air
execute unless block ~6 ~6 ~39 air run setblock ~6 ~6 ~39 air
fill ~7 ~6 ~6 ~7 ~6 ~8 air replace #kbt:arena/not_air
fill ~7 ~6 ~11 ~7 ~6 ~14 air replace #kbt:arena/not_air
fill ~7 ~6 ~35 ~7 ~6 ~39 air replace #kbt:arena/not_air
fill ~8 ~6 ~6 ~8 ~6 ~14 air replace #kbt:arena/not_air
fill ~8 ~6 ~35 ~10 ~6 ~40 air replace #kbt:arena/not_air
fill ~9 ~6 ~5 ~9 ~6 ~10 air replace #kbt:arena/not_air
execute unless block ~11 ~6 ~40 air run setblock ~11 ~6 ~40 air
fill ~17 ~6 ~5 ~17 ~6 ~10 air replace #kbt:arena/not_air
fill ~18 ~6 ~6 ~20 ~6 ~10 air replace #kbt:arena/not_air
fill ~19 ~6 ~30 ~19 ~6 ~40 air replace #kbt:arena/not_air
execute unless block ~20 ~6 ~34 air run setblock ~20 ~6 ~34 air
fill ~21 ~6 ~9 ~22 ~6 ~9 air replace #kbt:arena/not_air
fill ~23 ~6 ~6 ~24 ~6 ~7 air replace #kbt:arena/not_air
execute unless block ~24 ~6 ~40 air run setblock ~24 ~6 ~40 air
execute unless block ~25 ~6 ~7 air run setblock ~25 ~6 ~7 air
execute unless block ~25 ~6 ~39 air run setblock ~25 ~6 ~39 air
execute unless block ~26 ~6 ~ air run setblock ~26 ~6 ~ air
fill ~26 ~6 ~6 ~39 ~6 ~7 air replace #kbt:arena/not_air
fill ~26 ~6 ~39 ~27 ~6 ~40 air replace #kbt:arena/not_air
fill ~27 ~6 ~33 ~27 ~6 ~36 air replace #kbt:arena/not_air
fill ~32 ~6 ~17 ~32 ~6 ~20 air replace #kbt:arena/not_air
fill ~32 ~6 ~28 ~32 ~6 ~40 air replace #kbt:arena/not_air
fill ~33 ~6 ~17 ~33 ~6 ~21 air replace #kbt:arena/not_air
execute unless block ~33 ~6 ~29 air run setblock ~33 ~6 ~29 air
fill ~34 ~6 ~15 ~36 ~6 ~21 air replace #kbt:arena/not_air
fill ~34 ~6 ~29 ~34 ~6 ~33 air replace #kbt:arena/not_air
fill ~34 ~6 ~38 ~35 ~6 ~39 air replace #kbt:arena/not_air
fill ~35 ~6 ~29 ~37 ~6 ~29 air replace #kbt:arena/not_air
fill ~35 ~6 ~31 ~36 ~6 ~33 air replace #kbt:arena/not_air
fill ~36 ~6 ~38 ~36 ~6 ~40 air replace #kbt:arena/not_air
fill ~37 ~6 ~15 ~37 ~6 ~20 air replace #kbt:arena/not_air
fill ~38 ~6 ~11 ~38 ~6 ~20 air replace #kbt:arena/not_air
fill ~38 ~6 ~29 ~38 ~6 ~30 air replace #kbt:arena/not_air
execute unless block ~38 ~6 ~40 air run setblock ~38 ~6 ~40 air
fill ~39 ~6 ~11 ~39 ~6 ~25 air replace #kbt:arena/not_air
fill ~39 ~6 ~27 ~39 ~6 ~30 air replace #kbt:arena/not_air
fill ~40 ~6 ~12 ~40 ~6 ~15 air replace #kbt:arena/not_air
execute unless block ~40 ~6 ~18 air run setblock ~40 ~6 ~18 air
execute unless block ~40 ~6 ~40 air run setblock ~40 ~6 ~40 air
fill ~41 ~6 ~12 ~41 ~6 ~14 air replace #kbt:arena/not_air
execute unless block ~41 ~6 ~16 air run setblock ~41 ~6 ~16 air
fill ~4 ~7 ~7 ~4 ~7 ~8 air replace #kbt:arena/not_air
execute unless block ~6 ~7 ~10 air run setblock ~6 ~7 ~10 air
fill ~6 ~7 ~26 ~9 ~7 ~29 air replace #kbt:arena/not_air
fill ~6 ~7 ~34 ~6 ~7 ~35 air replace #kbt:arena/not_air
fill ~6 ~7 ~41 ~7 ~7 ~41 air replace #kbt:arena/not_air
fill ~7 ~7 ~6 ~8 ~7 ~7 air replace #kbt:arena/not_air
fill ~7 ~7 ~10 ~7 ~7 ~13 air replace #kbt:arena/not_air
fill ~7 ~7 ~34 ~9 ~7 ~39 air replace #kbt:arena/not_air
fill ~8 ~7 ~9 ~9 ~7 ~13 air replace #kbt:arena/not_air
fill ~9 ~7 ~5 ~10 ~7 ~7 air replace #kbt:arena/not_air
fill ~10 ~7 ~9 ~10 ~9 ~39 air replace #kbt:arena/not_air
fill ~11 ~7 ~5 ~15 ~8 ~39 air replace #kbt:arena/not_air
fill ~16 ~7 ~6 ~22 ~7 ~39 air replace #kbt:arena/not_air
fill ~23 ~7 ~6 ~32 ~7 ~32 air replace #kbt:arena/not_air
fill ~25 ~7 ~40 ~32 ~7 ~40 air replace #kbt:arena/not_air
execute unless block ~33 ~7 ~23 air run setblock ~33 ~7 ~23 air
fill ~33 ~7 ~27 ~33 ~7 ~32 air replace #kbt:arena/not_air
fill ~34 ~7 ~28 ~38 ~7 ~32 air replace #kbt:arena/not_air
execute unless block ~34 ~7 ~40 air run setblock ~34 ~7 ~40 air
fill ~39 ~7 ~27 ~39 ~7 ~32 air replace #kbt:arena/not_air
fill ~40 ~7 ~12 ~40 ~7 ~18 air replace #kbt:arena/not_air
fill ~40 ~7 ~21 ~40 ~7 ~22 air replace #kbt:arena/not_air
execute unless block ~40 ~7 ~26 air run setblock ~40 ~7 ~26 air
fill ~41 ~7 ~12 ~41 ~7 ~15 air replace #kbt:arena/not_air
fill ~6 ~8 ~26 ~6 ~8 ~31 air replace #kbt:arena/not_air
fill ~6 ~8 ~33 ~6 ~8 ~35 air replace #kbt:arena/not_air
fill ~7 ~8 ~6 ~8 ~8 ~8 air replace #kbt:arena/not_air
fill ~7 ~8 ~11 ~7 ~9 ~13 air replace #kbt:arena/not_air
fill ~7 ~8 ~26 ~7 ~8 ~30 air replace #kbt:arena/not_air
fill ~7 ~8 ~34 ~7 ~9 ~39 air replace #kbt:arena/not_air
fill ~8 ~8 ~10 ~8 ~8 ~13 air replace #kbt:arena/not_air
fill ~8 ~8 ~26 ~8 ~8 ~31 air replace #kbt:arena/not_air
fill ~8 ~8 ~33 ~8 ~8 ~39 air replace #kbt:arena/not_air
fill ~9 ~8 ~5 ~9 ~8 ~13 air replace #kbt:arena/not_air
fill ~9 ~8 ~26 ~9 ~8 ~39 air replace #kbt:arena/not_air
fill ~10 ~8 ~5 ~10 ~8 ~7 air replace #kbt:arena/not_air
fill ~16 ~8 ~5 ~16 ~8 ~40 air replace #kbt:arena/not_air
fill ~17 ~8 ~6 ~17 ~8 ~39 air replace #kbt:arena/not_air
fill ~18 ~8 ~6 ~21 ~8 ~40 air replace #kbt:arena/not_air
fill ~22 ~8 ~6 ~22 ~8 ~39 air replace #kbt:arena/not_air
fill ~23 ~8 ~6 ~24 ~8 ~34 air replace #kbt:arena/not_air
execute unless block ~23 ~8 ~37 air run setblock ~23 ~8 ~37 air
execute unless block ~23 ~8 ~39 air run setblock ~23 ~8 ~39 air
fill ~24 ~8 ~38 ~25 ~8 ~39 air replace #kbt:arena/not_air
fill ~25 ~8 ~6 ~25 ~8 ~33 air replace #kbt:arena/not_air
fill ~25 ~8 ~35 ~25 ~8 ~36 air replace #kbt:arena/not_air
fill ~26 ~8 ~6 ~32 ~10 ~32 air replace #kbt:arena/not_air
fill ~26 ~8 ~40 ~32 ~8 ~40 air replace #kbt:arena/not_air
fill ~33 ~8 ~24 ~33 ~8 ~32 air replace #kbt:arena/not_air
fill ~34 ~8 ~23 ~35 ~8 ~24 air replace #kbt:arena/not_air
fill ~34 ~8 ~27 ~34 ~8 ~32 air replace #kbt:arena/not_air
fill ~35 ~8 ~28 ~35 ~8 ~32 air replace #kbt:arena/not_air
execute unless block ~36 ~8 ~23 air run setblock ~36 ~8 ~23 air
fill ~36 ~8 ~27 ~36 ~8 ~32 air replace #kbt:arena/not_air
fill ~37 ~8 ~26 ~37 ~8 ~32 air replace #kbt:arena/not_air
fill ~38 ~8 ~23 ~38 ~8 ~25 air replace #kbt:arena/not_air
fill ~38 ~8 ~27 ~38 ~8 ~32 air replace #kbt:arena/not_air
fill ~39 ~8 ~23 ~39 ~8 ~26 air replace #kbt:arena/not_air
fill ~39 ~8 ~28 ~39 ~9 ~32 air replace #kbt:arena/not_air
fill ~40 ~8 ~11 ~40 ~8 ~17 air replace #kbt:arena/not_air
fill ~40 ~8 ~20 ~40 ~8 ~21 air replace #kbt:arena/not_air
fill ~40 ~8 ~24 ~40 ~8 ~25 air replace #kbt:arena/not_air
fill ~41 ~8 ~11 ~41 ~8 ~14 air replace #kbt:arena/not_air
fill ~6 ~9 ~26 ~6 ~9 ~30 air replace #kbt:arena/not_air
execute unless block ~6 ~9 ~34 air run setblock ~6 ~9 ~34 air
execute unless block ~6 ~9 ~36 air run setblock ~6 ~9 ~36 air
fill ~6 ~9 ~41 ~6 ~9 ~42 air replace #kbt:arena/not_air
fill ~7 ~9 ~6 ~8 ~9 ~7 air replace #kbt:arena/not_air
fill ~7 ~9 ~26 ~7 ~9 ~29 air replace #kbt:arena/not_air
execute unless block ~7 ~9 ~32 air run setblock ~7 ~9 ~32 air
fill ~8 ~9 ~9 ~9 ~9 ~13 air replace #kbt:arena/not_air
fill ~8 ~9 ~26 ~8 ~9 ~30 air replace #kbt:arena/not_air
fill ~8 ~9 ~33 ~9 ~9 ~39 air replace #kbt:arena/not_air
fill ~9 ~9 ~5 ~10 ~9 ~7 air replace #kbt:arena/not_air
fill ~9 ~9 ~26 ~9 ~9 ~29 air replace #kbt:arena/not_air
execute unless block ~9 ~9 ~31 air run setblock ~9 ~9 ~31 air
fill ~11 ~9 ~5 ~16 ~9 ~39 air replace #kbt:arena/not_air
fill ~17 ~9 ~5 ~17 ~9 ~40 air replace #kbt:arena/not_air
fill ~18 ~9 ~6 ~22 ~10 ~40 air replace #kbt:arena/not_air
fill ~23 ~9 ~5 ~23 ~9 ~33 air replace #kbt:arena/not_air
execute unless block ~23 ~9 ~35 air run setblock ~23 ~9 ~35 air
execute unless block ~23 ~9 ~38 air run setblock ~23 ~9 ~38 air
execute unless block ~23 ~9 ~40 air run setblock ~23 ~9 ~40 air
fill ~24 ~9 ~5 ~24 ~9 ~34 air replace #kbt:arena/not_air
fill ~24 ~9 ~39 ~25 ~9 ~39 air replace #kbt:arena/not_air
fill ~25 ~9 ~6 ~25 ~9 ~35 air replace #kbt:arena/not_air
fill ~27 ~9 ~40 ~33 ~9 ~40 air replace #kbt:arena/not_air
fill ~33 ~9 ~25 ~33 ~9 ~32 air replace #kbt:arena/not_air
fill ~34 ~9 ~23 ~34 ~9 ~25 air replace #kbt:arena/not_air
fill ~34 ~9 ~28 ~36 ~9 ~32 air replace #kbt:arena/not_air
execute unless block ~35 ~9 ~23 air run setblock ~35 ~9 ~23 air
execute unless block ~35 ~9 ~26 air run setblock ~35 ~9 ~26 air
execute unless block ~37 ~9 ~23 air run setblock ~37 ~9 ~23 air
fill ~37 ~9 ~27 ~37 ~9 ~32 air replace #kbt:arena/not_air
fill ~38 ~9 ~25 ~38 ~9 ~32 air replace #kbt:arena/not_air
fill ~39 ~9 ~23 ~39 ~9 ~25 air replace #kbt:arena/not_air
fill ~40 ~9 ~11 ~40 ~9 ~15 air replace #kbt:arena/not_air
fill ~40 ~9 ~19 ~40 ~9 ~26 air replace #kbt:arena/not_air
fill ~41 ~9 ~11 ~41 ~9 ~13 air replace #kbt:arena/not_air
fill ~6 ~10 ~26 ~6 ~10 ~29 air replace #kbt:arena/not_air
execute unless block ~6 ~10 ~31 air run setblock ~6 ~10 ~31 air
fill ~7 ~10 ~6 ~7 ~10 ~7 air replace #kbt:arena/not_air
fill ~7 ~10 ~10 ~7 ~10 ~13 air replace #kbt:arena/not_air
fill ~7 ~10 ~26 ~7 ~10 ~30 air replace #kbt:arena/not_air
fill ~7 ~10 ~33 ~8 ~10 ~39 air replace #kbt:arena/not_air
fill ~8 ~10 ~6 ~8 ~10 ~13 air replace #kbt:arena/not_air
fill ~8 ~10 ~26 ~8 ~10 ~29 air replace #kbt:arena/not_air
fill ~9 ~10 ~5 ~9 ~10 ~13 air replace #kbt:arena/not_air
fill ~9 ~10 ~26 ~9 ~10 ~30 air replace #kbt:arena/not_air
fill ~9 ~10 ~33 ~9 ~10 ~38 air replace #kbt:arena/not_air
fill ~10 ~10 ~5 ~11 ~10 ~38 air replace #kbt:arena/not_air
fill ~12 ~10 ~5 ~17 ~10 ~39 air replace #kbt:arena/not_air
fill ~23 ~10 ~6 ~25 ~10 ~33 air replace #kbt:arena/not_air
execute unless block ~23 ~10 ~36 air run setblock ~23 ~10 ~36 air
fill ~23 ~10 ~39 ~24 ~10 ~40 air replace #kbt:arena/not_air
fill ~25 ~10 ~38 ~25 ~10 ~40 air replace #kbt:arena/not_air
fill ~27 ~10 ~40 ~32 ~10 ~40 air replace #kbt:arena/not_air
fill ~33 ~10 ~23 ~33 ~10 ~26 air replace #kbt:arena/not_air
fill ~33 ~10 ~28 ~33 ~10 ~32 air replace #kbt:arena/not_air
fill ~34 ~10 ~27 ~36 ~10 ~32 air replace #kbt:arena/not_air
execute unless block ~36 ~10 ~23 air run setblock ~36 ~10 ~23 air
fill ~37 ~10 ~28 ~38 ~10 ~32 air replace #kbt:arena/not_air
fill ~38 ~10 ~23 ~39 ~10 ~23 air replace #kbt:arena/not_air
fill ~39 ~10 ~25 ~39 ~10 ~32 air replace #kbt:arena/not_air
fill ~40 ~10 ~11 ~40 ~10 ~14 air replace #kbt:arena/not_air
fill ~40 ~10 ~18 ~40 ~11 ~23 air replace #kbt:arena/not_air
execute unless block ~41 ~10 ~12 air run setblock ~41 ~10 ~12 air
fill ~6 ~11 ~26 ~9 ~11 ~29 air replace #kbt:arena/not_air
fill ~7 ~11 ~6 ~9 ~13 ~13 air replace #kbt:arena/not_air
fill ~7 ~11 ~34 ~9 ~11 ~38 air replace #kbt:arena/not_air
fill ~10 ~11 ~5 ~10 ~11 ~37 air replace #kbt:arena/not_air
fill ~11 ~11 ~5 ~12 ~11 ~38 air replace #kbt:arena/not_air
fill ~13 ~11 ~5 ~16 ~11 ~39 air replace #kbt:arena/not_air
fill ~17 ~11 ~6 ~17 ~11 ~39 air replace #kbt:arena/not_air
fill ~18 ~11 ~5 ~18 ~11 ~39 air replace #kbt:arena/not_air
fill ~19 ~11 ~6 ~22 ~11 ~40 air replace #kbt:arena/not_air
fill ~23 ~11 ~6 ~32 ~11 ~32 air replace #kbt:arena/not_air
fill ~23 ~11 ~40 ~26 ~11 ~40 air replace #kbt:arena/not_air
fill ~28 ~11 ~40 ~32 ~11 ~40 air replace #kbt:arena/not_air
execute unless block ~33 ~11 ~26 air run setblock ~33 ~11 ~26 air
fill ~33 ~11 ~28 ~39 ~11 ~32 air replace #kbt:arena/not_air
execute unless block ~34 ~11 ~40 air run setblock ~34 ~11 ~40 air
execute unless block ~40 ~11 ~10 air run setblock ~40 ~11 ~10 air
execute unless block ~40 ~11 ~12 air run setblock ~40 ~11 ~12 air
fill ~6 ~12 ~26 ~6 ~13 ~30 air replace #kbt:arena/not_air
fill ~7 ~12 ~26 ~8 ~13 ~29 air replace #kbt:arena/not_air
fill ~7 ~12 ~34 ~7 ~12 ~39 air replace #kbt:arena/not_air
fill ~8 ~12 ~33 ~8 ~12 ~39 air replace #kbt:arena/not_air
fill ~9 ~12 ~26 ~9 ~13 ~30 air replace #kbt:arena/not_air
execute unless block ~9 ~12 ~32 air run setblock ~9 ~12 ~32 air
fill ~9 ~12 ~34 ~9 ~12 ~39 air replace #kbt:arena/not_air
fill ~10 ~12 ~5 ~17 ~12 ~39 air replace #kbt:arena/not_air
fill ~18 ~12 ~6 ~18 ~12 ~39 air replace #kbt:arena/not_air
fill ~19 ~12 ~6 ~21 ~12 ~40 air replace #kbt:arena/not_air
fill ~22 ~12 ~6 ~22 ~12 ~39 air replace #kbt:arena/not_air
fill ~23 ~12 ~6 ~25 ~12 ~33 air replace #kbt:arena/not_air
fill ~23 ~12 ~39 ~25 ~12 ~40 air replace #kbt:arena/not_air
fill ~26 ~12 ~6 ~32 ~13 ~32 air replace #kbt:arena/not_air
fill ~28 ~12 ~40 ~31 ~12 ~40 air replace #kbt:arena/not_air
fill ~33 ~12 ~23 ~33 ~12 ~32 air replace #kbt:arena/not_air
execute unless block ~33 ~12 ~45 air run setblock ~33 ~12 ~45 air
fill ~34 ~12 ~28 ~35 ~12 ~32 air replace #kbt:arena/not_air
execute unless block ~35 ~12 ~40 air run setblock ~35 ~12 ~40 air
fill ~36 ~12 ~27 ~36 ~12 ~32 air replace #kbt:arena/not_air
fill ~37 ~12 ~28 ~37 ~12 ~32 air replace #kbt:arena/not_air
fill ~38 ~12 ~27 ~38 ~12 ~32 air replace #kbt:arena/not_air
fill ~39 ~12 ~23 ~39 ~12 ~32 air replace #kbt:arena/not_air
fill ~40 ~12 ~19 ~40 ~12 ~23 air replace #kbt:arena/not_air
execute unless block ~41 ~12 ~18 air run setblock ~41 ~12 ~18 air
fill ~7 ~13 ~34 ~9 ~13 ~39 air replace #kbt:arena/not_air
fill ~10 ~13 ~6 ~10 ~13 ~39 air replace #kbt:arena/not_air
fill ~11 ~13 ~5 ~14 ~13 ~39 air replace #kbt:arena/not_air
fill ~15 ~13 ~6 ~18 ~13 ~39 air replace #kbt:arena/not_air
fill ~19 ~13 ~6 ~22 ~13 ~40 air replace #kbt:arena/not_air
fill ~23 ~13 ~6 ~23 ~13 ~32 air replace #kbt:arena/not_air
execute unless block ~23 ~13 ~34 air run setblock ~23 ~13 ~34 air
execute unless block ~23 ~13 ~39 air run setblock ~23 ~13 ~39 air
fill ~24 ~13 ~6 ~25 ~13 ~33 air replace #kbt:arena/not_air
execute unless block ~24 ~13 ~40 air run setblock ~24 ~13 ~40 air
fill ~33 ~13 ~23 ~33 ~13 ~25 air replace #kbt:arena/not_air
fill ~33 ~13 ~27 ~36 ~13 ~32 air replace #kbt:arena/not_air
fill ~37 ~13 ~28 ~38 ~13 ~32 air replace #kbt:arena/not_air
fill ~38 ~13 ~23 ~39 ~13 ~23 air replace #kbt:arena/not_air
fill ~39 ~13 ~26 ~39 ~13 ~32 air replace #kbt:arena/not_air
execute unless block ~40 ~13 ~19 air run setblock ~40 ~13 ~19 air
fill ~40 ~13 ~21 ~40 ~13 ~23 air replace #kbt:arena/not_air
execute unless block ~43 ~13 ~40 air run setblock ~43 ~13 ~40 air
execute unless block ~6 ~14 ~27 air run setblock ~6 ~14 ~27 air
fill ~6 ~14 ~29 ~6 ~14 ~30 air replace #kbt:arena/not_air
fill ~7 ~14 ~6 ~8 ~15 ~15 air replace #kbt:arena/not_air
fill ~7 ~14 ~24 ~8 ~20 ~33 air replace #kbt:arena/not_air
fill ~9 ~14 ~6 ~12 ~14 ~33 air replace #kbt:arena/not_air
fill ~13 ~14 ~5 ~17 ~14 ~33 air replace #kbt:arena/not_air
fill ~18 ~14 ~6 ~33 ~14 ~33 air replace #kbt:arena/not_air
fill ~19 ~14 ~40 ~22 ~15 ~40 air replace #kbt:arena/not_air
fill ~24 ~14 ~39 ~24 ~17 ~39 air replace #kbt:arena/not_air
execute unless block ~30 ~14 ~40 air run setblock ~30 ~14 ~40 air
fill ~39 ~14 ~24 ~39 ~20 ~26 air replace #kbt:arena/not_air
fill ~40 ~14 ~20 ~40 ~14 ~23 air replace #kbt:arena/not_air
fill ~9 ~15 ~6 ~10 ~15 ~33 air replace #kbt:arena/not_air
fill ~11 ~15 ~5 ~12 ~15 ~33 air replace #kbt:arena/not_air
fill ~13 ~15 ~6 ~13 ~15 ~33 air replace #kbt:arena/not_air
fill ~14 ~15 ~5 ~14 ~15 ~33 air replace #kbt:arena/not_air
fill ~15 ~15 ~6 ~33 ~15 ~33 air replace #kbt:arena/not_air
fill ~28 ~15 ~40 ~28 ~16 ~40 air replace #kbt:arena/not_air
execute unless block ~6 ~16 ~28 air run setblock ~6 ~16 ~28 air
fill ~7 ~16 ~6 ~7 ~16 ~16 air replace #kbt:arena/not_air
fill ~8 ~16 ~6 ~8 ~16 ~15 air replace #kbt:arena/not_air
fill ~9 ~16 ~6 ~33 ~16 ~33 air replace #kbt:arena/not_air
execute unless block ~21 ~16 ~40 air run setblock ~21 ~16 ~40 air
execute unless block ~23 ~16 ~40 air run setblock ~23 ~16 ~40 air
execute unless block ~35 ~16 ~40 air run setblock ~35 ~16 ~40 air
execute unless block ~35 ~16 ~42 air run setblock ~35 ~16 ~42 air
fill ~7 ~17 ~6 ~8 ~20 ~15 air replace #kbt:arena/not_air
fill ~9 ~17 ~6 ~11 ~18 ~33 air replace #kbt:arena/not_air
fill ~12 ~17 ~5 ~13 ~17 ~33 air replace #kbt:arena/not_air
fill ~14 ~17 ~6 ~33 ~17 ~33 air replace #kbt:arena/not_air
fill ~21 ~17 ~40 ~22 ~17 ~40 air replace #kbt:arena/not_air
execute unless block ~9 ~18 ~42 air run setblock ~9 ~18 ~42 air
fill ~12 ~18 ~5 ~12 ~18 ~33 air replace #kbt:arena/not_air
fill ~13 ~18 ~6 ~33 ~18 ~33 air replace #kbt:arena/not_air
execute unless block ~20 ~18 ~40 air run setblock ~20 ~18 ~40 air
fill ~24 ~18 ~39 ~24 ~18 ~40 air replace #kbt:arena/not_air
execute unless block ~33 ~18 ~40 air run setblock ~33 ~18 ~40 air
execute unless block ~40 ~18 ~41 air run setblock ~40 ~18 ~41 air
execute unless block ~6 ~19 ~30 air run setblock ~6 ~19 ~30 air
execute unless block ~6 ~19 ~32 air run setblock ~6 ~19 ~32 air
fill ~9 ~19 ~6 ~18 ~19 ~33 air replace #kbt:arena/not_air
fill ~19 ~19 ~5 ~19 ~19 ~33 air replace #kbt:arena/not_air
fill ~20 ~19 ~6 ~33 ~19 ~33 air replace #kbt:arena/not_air
fill ~24 ~19 ~39 ~24 ~20 ~39 air replace #kbt:arena/not_air
execute unless block ~25 ~19 ~43 air run setblock ~25 ~19 ~43 air
fill ~29 ~19 ~40 ~32 ~20 ~40 air replace #kbt:arena/not_air
execute unless block ~34 ~19 ~5 air run setblock ~34 ~19 ~5 air
execute unless block ~38 ~19 ~41 air run setblock ~38 ~19 ~41 air
execute unless block ~40 ~19 ~45 air run setblock ~40 ~19 ~45 air
execute unless block ~44 ~19 ~41 air run setblock ~44 ~19 ~41 air
fill ~6 ~20 ~29 ~6 ~20 ~33 air replace #kbt:arena/not_air
fill ~6 ~20 ~35 ~6 ~20 ~36 air replace #kbt:arena/not_air
fill ~9 ~20 ~6 ~33 ~20 ~33 air replace #kbt:arena/not_air
execute unless block ~37 ~20 ~42 air run setblock ~37 ~20 ~42 air
execute unless block ~5 ~21 ~34 air run setblock ~5 ~21 ~34 air
fill ~6 ~21 ~28 ~6 ~21 ~35 air replace #kbt:arena/not_air
fill ~7 ~21 ~28 ~8 ~21 ~32 air replace #kbt:arena/not_air
execute unless block ~8 ~21 ~37 air run setblock ~8 ~21 ~37 air
execute unless block ~8 ~21 ~43 air run setblock ~8 ~21 ~43 air
fill ~9 ~21 ~22 ~9 ~21 ~25 air replace #kbt:arena/not_air
fill ~9 ~21 ~27 ~9 ~21 ~32 air replace #kbt:arena/not_air
fill ~9 ~21 ~34 ~9 ~21 ~35 air replace #kbt:arena/not_air
fill ~10 ~21 ~21 ~10 ~21 ~31 air replace #kbt:arena/not_air
execute unless block ~10 ~21 ~39 air run setblock ~10 ~21 ~39 air
fill ~11 ~21 ~21 ~11 ~21 ~30 air replace #kbt:arena/not_air
execute unless block ~11 ~21 ~32 air run setblock ~11 ~21 ~32 air
fill ~12 ~21 ~21 ~12 ~21 ~29 air replace #kbt:arena/not_air
fill ~13 ~21 ~22 ~13 ~21 ~32 air replace #kbt:arena/not_air
fill ~14 ~21 ~22 ~14 ~21 ~31 air replace #kbt:arena/not_air
fill ~15 ~21 ~22 ~15 ~21 ~29 air replace #kbt:arena/not_air
fill ~15 ~21 ~32 ~15 ~21 ~33 air replace #kbt:arena/not_air
execute unless block ~17 ~21 ~35 air run setblock ~17 ~21 ~35 air
execute unless block ~17 ~21 ~39 air run setblock ~17 ~21 ~39 air
execute unless block ~19 ~21 ~23 air run setblock ~19 ~21 ~23 air
fill ~20 ~21 ~23 ~20 ~21 ~24 air replace #kbt:arena/not_air
fill ~21 ~21 ~20 ~21 ~21 ~26 air replace #kbt:arena/not_air
fill ~21 ~21 ~30 ~21 ~21 ~40 air replace #kbt:arena/not_air
fill ~22 ~21 ~19 ~22 ~21 ~24 air replace #kbt:arena/not_air
fill ~22 ~21 ~28 ~22 ~21 ~40 air replace #kbt:arena/not_air
fill ~23 ~21 ~18 ~23 ~21 ~24 air replace #kbt:arena/not_air
fill ~23 ~21 ~28 ~23 ~21 ~41 air replace #kbt:arena/not_air
fill ~24 ~21 ~17 ~24 ~21 ~25 air replace #kbt:arena/not_air
fill ~24 ~21 ~29 ~24 ~21 ~37 air replace #kbt:arena/not_air
fill ~25 ~21 ~18 ~25 ~21 ~25 air replace #kbt:arena/not_air
fill ~26 ~21 ~17 ~26 ~21 ~24 air replace #kbt:arena/not_air
fill ~27 ~21 ~14 ~27 ~21 ~25 air replace #kbt:arena/not_air
fill ~28 ~21 ~14 ~28 ~21 ~23 air replace #kbt:arena/not_air
fill ~29 ~21 ~10 ~29 ~21 ~12 air replace #kbt:arena/not_air
fill ~29 ~21 ~20 ~29 ~21 ~21 air replace #kbt:arena/not_air
fill ~29 ~21 ~34 ~29 ~21 ~42 air replace #kbt:arena/not_air
fill ~30 ~21 ~11 ~30 ~21 ~12 air replace #kbt:arena/not_air
fill ~30 ~21 ~14 ~30 ~21 ~21 air replace #kbt:arena/not_air
fill ~30 ~21 ~35 ~30 ~21 ~42 air replace #kbt:arena/not_air
execute unless block ~31 ~21 ~6 air run setblock ~31 ~21 ~6 air
fill ~31 ~21 ~14 ~31 ~21 ~18 air replace #kbt:arena/not_air
fill ~31 ~21 ~35 ~32 ~21 ~41 air replace #kbt:arena/not_air
fill ~32 ~21 ~5 ~33 ~21 ~19 air replace #kbt:arena/not_air
fill ~34 ~21 ~6 ~34 ~21 ~20 air replace #kbt:arena/not_air
execute unless block ~34 ~21 ~41 air run setblock ~34 ~21 ~41 air
fill ~35 ~21 ~5 ~35 ~21 ~20 air replace #kbt:arena/not_air
fill ~36 ~21 ~6 ~36 ~21 ~21 air replace #kbt:arena/not_air
fill ~37 ~21 ~15 ~37 ~21 ~19 air replace #kbt:arena/not_air
execute unless block ~37 ~21 ~39 air run setblock ~37 ~21 ~39 air
execute unless block ~38 ~21 ~16 air run setblock ~38 ~21 ~16 air
execute unless block ~38 ~21 ~20 air run setblock ~38 ~21 ~20 air
execute unless block ~6 ~22 ~26 air run setblock ~6 ~22 ~26 air
execute unless block ~6 ~22 ~35 air run setblock ~6 ~22 ~35 air
fill ~7 ~22 ~26 ~7 ~22 ~30 air replace #kbt:arena/not_air
execute unless block ~7 ~22 ~32 air run setblock ~7 ~22 ~32 air
fill ~8 ~22 ~27 ~8 ~22 ~32 air replace #kbt:arena/not_air
fill ~9 ~22 ~27 ~9 ~22 ~31 air replace #kbt:arena/not_air
execute unless block ~9 ~22 ~33 air run setblock ~9 ~22 ~33 air
fill ~9 ~22 ~37 ~9 ~22 ~38 air replace #kbt:arena/not_air
fill ~10 ~22 ~30 ~10 ~22 ~33 air replace #kbt:arena/not_air
execute unless block ~10 ~22 ~35 air run setblock ~10 ~22 ~35 air
fill ~24 ~22 ~17 ~24 ~22 ~24 air replace #kbt:arena/not_air
fill ~25 ~22 ~17 ~25 ~22 ~25 air replace #kbt:arena/not_air
fill ~29 ~22 ~36 ~29 ~22 ~43 air replace #kbt:arena/not_air
fill ~30 ~22 ~35 ~30 ~22 ~40 air replace #kbt:arena/not_air
execute unless block ~31 ~22 ~17 air run setblock ~31 ~22 ~17 air
fill ~31 ~22 ~34 ~31 ~22 ~41 air replace #kbt:arena/not_air
fill ~32 ~22 ~14 ~32 ~22 ~19 air replace #kbt:arena/not_air
fill ~32 ~22 ~35 ~32 ~22 ~40 air replace #kbt:arena/not_air
execute unless block ~32 ~22 ~44 air run setblock ~32 ~22 ~44 air
execute unless block ~33 ~22 ~6 air run setblock ~33 ~22 ~6 air
fill ~33 ~22 ~15 ~33 ~22 ~19 air replace #kbt:arena/not_air
fill ~34 ~22 ~14 ~34 ~22 ~15 air replace #kbt:arena/not_air
fill ~34 ~22 ~17 ~34 ~22 ~18 air replace #kbt:arena/not_air
execute unless block ~34 ~22 ~20 air run setblock ~34 ~22 ~20 air
execute unless block ~35 ~22 ~14 air run setblock ~35 ~22 ~14 air
execute unless block ~35 ~22 ~17 air run setblock ~35 ~22 ~17 air
fill ~36 ~22 ~18 ~37 ~22 ~18 air replace #kbt:arena/not_air
fill ~36 ~22 ~20 ~36 ~22 ~21 air replace #kbt:arena/not_air
fill ~37 ~22 ~20 ~38 ~22 ~20 air replace #kbt:arena/not_air
execute if score units_lower bastion.temp matches 1 run function bastionbuilder:internal/fast/un/reset/0
execute if score units_lower bastion.temp matches 2 run function bastionbuilder:internal/fast/un/reset/1
execute if score units_lower bastion.temp matches 3 run function bastionbuilder:internal/fast/un/reset/2
execute if score units_lower bastion.temp matches 4 run function bastionbuilder:internal/fast/un/reset/3
execute if score units_lower bastion.temp matches 5 run function bastionbuilder:internal/fast/un/reset/4
execute if score units_lower bastion.temp matches 6 run function bastionbuilder:internal/fast/un/reset/5
execute if score units_lower bastion.temp matches 7 run function bastionbuilder:internal/fast/un/reset/6
execute if score units_lower bastion.temp matches 8 run function bastionbuilder:internal/fast/un/reset/7
execute if score units_lower bastion.temp matches 9 run function bastionbuilder:internal/fast/un/reset/8
execute if score units_lower bastion.temp matches 10 run function bastionbuilder:internal/fast/un/reset/9
execute if score units_lower bastion.temp matches 11 run function bastionbuilder:internal/fast/un/reset/10
execute if score units_lower bastion.temp matches 12 run function bastionbuilder:internal/fast/un/reset/11
execute if score units_lower bastion.temp matches 13 run function bastionbuilder:internal/fast/un/reset/12
execute if score units_lower bastion.temp matches 14 run function bastionbuilder:internal/fast/un/reset/13
execute if score units_lower bastion.temp matches 15 run function bastionbuilder:internal/fast/un/reset/14
execute if score units_lower bastion.temp matches 16 run function bastionbuilder:internal/fast/un/reset/15
execute if score units_lower bastion.temp matches 17 run function bastionbuilder:internal/fast/un/reset/16
execute if score units_lower bastion.temp matches 18 run function bastionbuilder:internal/fast/un/reset/17
execute if score units_lower bastion.temp matches 19 run function bastionbuilder:internal/fast/un/reset/18
execute if score units_lower bastion.temp matches 20 run function bastionbuilder:internal/fast/un/reset/19
execute if score units_lower bastion.temp matches 21 run function bastionbuilder:internal/fast/un/reset/20
execute if score units_lower bastion.temp matches 22 run function bastionbuilder:internal/fast/un/reset/21
execute if score units_lower bastion.temp matches 23 run function bastionbuilder:internal/fast/un/reset/22
execute if score units_lower bastion.temp matches 24 run function bastionbuilder:internal/fast/un/reset/23
execute if score units_lower bastion.temp matches 25 run function bastionbuilder:internal/fast/un/reset/24
execute if score units_lower bastion.temp matches 26 run function bastionbuilder:internal/fast/un/reset/25
execute if score units_lower bastion.temp matches 27 run function bastionbuilder:internal/fast/un/reset/26
execute if score units_lower bastion.temp matches 28 run function bastionbuilder:internal/fast/un/reset/27
execute if score units_lower bastion.temp matches 29 run function bastionbuilder:internal/fast/un/reset/28
execute if score units_lower bastion.temp matches 30 run function bastionbuilder:internal/fast/un/reset/29
execute if score units_lower bastion.temp matches 31 run function bastionbuilder:internal/fast/un/reset/30
execute if score units_lower bastion.temp matches 32 run function bastionbuilder:internal/fast/un/reset/31
execute if score units_lower bastion.temp matches 33 run function bastionbuilder:internal/fast/un/reset/32
execute if score units_lower bastion.temp matches 34 run function bastionbuilder:internal/fast/un/reset/33
execute if score units_lower bastion.temp matches 35 run function bastionbuilder:internal/fast/un/reset/34
execute if score units_lower bastion.temp matches 36 run function bastionbuilder:internal/fast/un/reset/35
execute if score units_lower bastion.temp matches 37 run function bastionbuilder:internal/fast/un/reset/36
execute if score units_lower bastion.temp matches 38 run function bastionbuilder:internal/fast/un/reset/37
execute if score units_lower bastion.temp matches 39 run function bastionbuilder:internal/fast/un/reset/38
execute if score units_lower bastion.temp matches 40 run function bastionbuilder:internal/fast/un/reset/39
execute if score units_lower bastion.temp matches 41 run function bastionbuilder:internal/fast/un/reset/40
execute if score units_lower bastion.temp matches 42 run function bastionbuilder:internal/fast/un/reset/41
execute if score units_lower bastion.temp matches 43 run function bastionbuilder:internal/fast/un/reset/42
execute if score units_lower bastion.temp matches 44 run function bastionbuilder:internal/fast/un/reset/43
execute if score units_lower bastion.temp matches 45 run function bastionbuilder:internal/fast/un/reset/44
execute if score units_lower bastion.temp matches 46 run function bastionbuilder:internal/fast/un/reset/45
execute if score units_lower bastion.temp matches 47 run function bastionbuilder:internal/fast/un/reset/46
execute if score units_lower bastion.temp matches 48 run function bastionbuilder:internal/fast/un/reset/47
execute if score units_lower bastion.temp matches 49 run function bastionbuilder:internal/fast/un/reset/48
execute if score units_lower bastion.temp matches 50 run function bastionbuilder:internal/fast/un/reset/49
execute if score units_lower bastion.temp matches 51 run function bastionbuilder:internal/fast/un/reset/50
execute if score units_lower bastion.temp matches 52 run function bastionbuilder:internal/fast/un/reset/51
execute if score units_lower bastion.temp matches 53 run function bastionbuilder:internal/fast/un/reset/52
execute if score units_lower bastion.temp matches 54 run function bastionbuilder:internal/fast/un/reset/53
execute if score units_lower bastion.temp matches 55 run function bastionbuilder:internal/fast/un/reset/54
execute if score units_lower bastion.temp matches 56 run function bastionbuilder:internal/fast/un/reset/55
execute if score units_lower bastion.temp matches 57 run function bastionbuilder:internal/fast/un/reset/56
execute if score units_lower bastion.temp matches 58 run function bastionbuilder:internal/fast/un/reset/57
execute if score units_lower bastion.temp matches 59 run function bastionbuilder:internal/fast/un/reset/58
execute if score units_lower bastion.temp matches 60 run function bastionbuilder:internal/fast/un/reset/59
execute if score units_lower bastion.temp matches 61 run function bastionbuilder:internal/fast/un/reset/60
execute if score units_lower bastion.temp matches 62 run function bastionbuilder:internal/fast/un/reset/61
execute if score units_lower bastion.temp matches 63 run function bastionbuilder:internal/fast/un/reset/62
execute if score units_lower bastion.temp matches 64 run function bastionbuilder:internal/fast/un/reset/63
execute if score units_lower bastion.temp matches 65 run function bastionbuilder:internal/fast/un/reset/64
execute if score units_lower bastion.temp matches 66 run function bastionbuilder:internal/fast/un/reset/65
execute if score units_lower bastion.temp matches 67 run function bastionbuilder:internal/fast/un/reset/66
execute if score units_lower bastion.temp matches 68 run function bastionbuilder:internal/fast/un/reset/67
execute if score units_lower bastion.temp matches 69 run function bastionbuilder:internal/fast/un/reset/68
execute if score units_lower bastion.temp matches 70 run function bastionbuilder:internal/fast/un/reset/69
execute if score units_lower bastion.temp matches 71 run function bastionbuilder:internal/fast/un/reset/70
execute if score units_lower bastion.temp matches 72 run function bastionbuilder:internal/fast/un/reset/71
execute if score units_lower bastion.temp matches 73 run function bastionbuilder:internal/fast/un/reset/72
execute if score units_lower bastion.temp matches 74 run function bastionbuilder:internal/fast/un/reset/73
execute if score units_lower bastion.temp matches 75 run function bastionbuilder:internal/fast/un/reset/74
execute if score units_lower bastion.temp matches 76 run function bastionbuilder:internal/fast/un/reset/75
execute if score units_lower bastion.temp matches 77 run function bastionbuilder:internal/fast/un/reset/76
execute if score units_lower bastion.temp matches 78 run function bastionbuilder:internal/fast/un/reset/77
execute if score units_lower bastion.temp matches 79 run function bastionbuilder:internal/fast/un/reset/78
execute if score units_lower bastion.temp matches 80 run function bastionbuilder:internal/fast/un/reset/79
execute if score units_lower bastion.temp matches 81 run function bastionbuilder:internal/fast/un/reset/80
execute if score units_lower bastion.temp matches 82 run function bastionbuilder:internal/fast/un/reset/81
execute if score units_lower bastion.temp matches 83 run function bastionbuilder:internal/fast/un/reset/82
execute if score units_lower bastion.temp matches 84 run function bastionbuilder:internal/fast/un/reset/83
execute if score units_lower bastion.temp matches 85 run function bastionbuilder:internal/fast/un/reset/84
execute if score units_lower bastion.temp matches 86 run function bastionbuilder:internal/fast/un/reset/85
execute if score units_lower bastion.temp matches 87 run function bastionbuilder:internal/fast/un/reset/86
execute if score units_lower bastion.temp matches 88 run function bastionbuilder:internal/fast/un/reset/87
execute if score units_lower bastion.temp matches 89 run function bastionbuilder:internal/fast/un/reset/88
execute if score units_lower bastion.temp matches 90 run function bastionbuilder:internal/fast/un/reset/89
execute if score units_lower bastion.temp matches 91 run function bastionbuilder:internal/fast/un/reset/90
execute if score units_lower bastion.temp matches 92 run function bastionbuilder:internal/fast/un/reset/91
execute if score units_lower bastion.temp matches 93 run function bastionbuilder:internal/fast/un/reset/92
execute if score units_lower bastion.temp matches 94 run function bastionbuilder:internal/fast/un/reset/93
execute if score units_lower bastion.temp matches 95 run function bastionbuilder:internal/fast/un/reset/94
execute if score units_lower bastion.temp matches 96 run function bastionbuilder:internal/fast/un/reset/95
execute if score units_lower bastion.temp matches 97 run function bastionbuilder:internal/fast/un/reset/96
execute if score units_lower bastion.temp matches 98 run function bastionbuilder:internal/fast/un/reset/97
execute if score units_lower bastion.temp matches 99 run function bastionbuilder:internal/fast/un/reset/98
execute if score units_lower bastion.temp matches 100 run function bastionbuilder:internal/fast/un/reset/99

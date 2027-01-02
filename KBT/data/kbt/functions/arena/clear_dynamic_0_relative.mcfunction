# Edited cores reload both templates. Reused cores need their original lava levels back.
execute if score #bb_clean_fixed kbt.settings matches 1 run function kbt:arena/restore_bridge_lava
execute unless score #bb_clean_fixed kbt.settings matches 1 run function kbt:arena/clear_bridge_holes
execute unless score #run_floor kbt.settings matches 2 run function kbt:arena/clear_bridge_spill
execute if score #run_floor kbt.settings matches 2 run setblock ~-1 161 ~8 netherrack
execute if score #run_floor kbt.settings matches 2 run setblock ~-1 163 ~8 netherrack
execute if score #run_floor kbt.settings matches 2 run fill ~3 185 ~24 ~3 186 ~25 netherrack
execute if score #run_floor kbt.settings matches 2 run fill ~3 186 ~26 ~3 186 ~28 netherrack
execute if score #run_floor kbt.settings matches 2 run fill ~3 188 ~26 ~3 188 ~28 netherrack
fill ~3 161 ~21 ~5 161 ~21 air
fill ~4 157 ~20 ~5 159 ~20 air
fill ~4 159 ~21 ~5 160 ~21 air
setblock ~5 171 ~3 air
fill ~6 171 ~4 ~9 171 ~4 air
fill ~6 178 ~4 ~7 178 ~4 air
setblock ~7 162 ~10 air
fill ~7 163 ~22 ~10 163 ~22 air
fill ~7 167 ~23 ~7 169 ~23 air
fill ~7 171 ~3 ~8 171 ~3 air
setblock ~7 177 ~4 air
fill ~7 178 ~5 ~7 178 ~6 air
setblock ~8 163 ~21 air
fill ~8 164 ~22 ~9 169 ~22 air
fill ~8 166 ~24 ~9 167 ~24 air
fill ~9 163 ~24 ~9 164 ~24 air
fill ~9 164 ~25 ~9 166 ~25 air
fill ~10 163 ~23 ~12 169 ~23 air
fill ~12 163 ~7 ~12 167 ~7 air
fill ~13 155 ~15 ~15 155 ~15 air
fill ~14 161 ~21 ~14 162 ~21 air
fill ~14 163 ~7 ~14 167 ~7 air
fill ~15 154 ~14 ~15 155 ~14 air
setblock ~15 154 ~15 air

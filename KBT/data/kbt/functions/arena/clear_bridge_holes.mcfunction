# A hole in the lower core can drain the entrance onto the eastern floor.
execute unless score #bb_clean_fixed kbt.settings matches 1 run fill ~-6 129 ~-4 ~24 152 ~29 air replace minecraft:lava
fill ~6 157 ~20 ~6 158 ~20 air
fill ~7 155 ~18 ~7 157 ~18 air
fill ~7 157 ~19 ~8 158 ~19 air
fill ~7 158 ~20 ~8 160 ~20 air
fill ~8 157 ~17 ~8 157 ~18 air
setblock ~8 161 ~20 air
fill ~13 156 ~20 ~13 160 ~20 air
setblock ~13 160 ~28 air
execute if score #run_floor kbt.settings matches 2 run fill ~16 155 ~22 ~16 161 ~22 air
execute if score #run_floor kbt.settings matches 2 run fill ~16 159 ~23 ~16 161 ~23 air
execute if score #run_floor kbt.settings matches 2 run fill ~16 160 ~24 ~16 161 ~25 air
execute unless score #run_floor kbt.settings matches 2 run fill ~16 130 ~14 ~16 153 ~15 air replace minecraft:lava
execute unless score #run_floor kbt.settings matches 2 run fill ~16 130 ~24 ~16 161 ~27 air replace minecraft:lava
execute unless score #run_floor kbt.settings matches 2 run fill ~9 129 ~7 ~23 129 ~34 air replace minecraft:lava

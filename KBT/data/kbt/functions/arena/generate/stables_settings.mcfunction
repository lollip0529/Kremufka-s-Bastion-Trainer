execute if score #gp_generation kbt.settings matches 1 if score #s_good_gap kbt.settings matches 1 run function kbt:practice/stables/guarantee_gap
execute if score #gp_generation kbt.settings matches 1 if score #s_bad_gap kbt.settings matches 1 run function kbt:practice/stables/guarantee_bad_gap
execute if score #gp_generation kbt.settings matches 1 if score #s_triple_chest kbt.settings matches 1 run function kbt:practice/stables/guarantee_ramparts
execute if score #gp_generation kbt.settings matches 1 unless score #s_triple_chest kbt.settings matches 1 if score #s_lantern_chest kbt.settings matches 1 run function kbt:practice/stables/guarantee_ramparts
execute if score #gp_generation kbt.settings matches 1 unless score #s_triple_chest kbt.settings matches 1 unless score #s_lantern_chest kbt.settings matches 1 if score #s_single_chest kbt.settings matches 1 run function kbt:practice/stables/guarantee_ramparts

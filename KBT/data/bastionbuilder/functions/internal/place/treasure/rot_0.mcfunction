execute unless score #gp_slice kbt.settings matches 2 run function bastionbuilder:internal/fast/init
execute unless score #gp_slice kbt.settings matches 2 run execute positioned ~ ~ ~ run function bastionbuilder:internal/place/treasure/lower/lower/random_lower/rot_0
execute unless score #gp_slice kbt.settings matches 1 run function bastionbuilder:internal/place/treasure/finish

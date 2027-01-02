scoreboard players set #gen_precleaned kbt.settings 1
execute unless score #gen_target kbt.settings matches 1..2 if score #gen_shift kbt.settings matches 3 positioned ~-9 130 991 run function bastionbuilder:generate
execute if score #gen_target kbt.settings matches 0 if score #gen_shift kbt.settings matches 2 positioned ~-8 130 991 run function bastionbuilder:generate
execute unless score #gen_target kbt.settings matches 1..2 if score #gen_shift kbt.settings matches 1 positioned ~-8 130 992 run function bastionbuilder:generate
execute unless score #gen_target kbt.settings matches 1..2 if score #gen_shift kbt.settings matches 0 positioned ~ 130 1000 run function bastionbuilder:generate
execute if score #gen_target kbt.settings matches 1 if score #gen_shift kbt.settings matches 4 positioned ~-9 132 992 run function bastionbuilder:generate
execute if score #gen_target kbt.settings matches 1 if score #gen_shift kbt.settings matches 1 positioned ~-8 132 992 run function bastionbuilder:generate
execute if score #gen_target kbt.settings matches 1 if score #gen_shift kbt.settings matches 0 positioned ~ 132 1000 run function bastionbuilder:generate
execute if score #gen_target kbt.settings matches 2 if score #gen_shift kbt.settings matches 1 positioned ~-8 129 992 run function bastionbuilder:generate
execute if score #gen_target kbt.settings matches 2 if score #gen_shift kbt.settings matches 0 positioned ~ 129 1000 run function bastionbuilder:generate
scoreboard players set #gen_precleaned kbt.settings 0
execute unless score #gp_slice kbt.settings matches 1 run function kbt:arena/generate/complete

scoreboard players set max bastion.rng 100
function bastionbuilder:internal/utils/rng/new_int
scoreboard players operation units_lower bastion.temp = out bastion.rng
scoreboard players set #bb_u_same bastion.temp 0
execute if score #bb_clean kbt.settings matches 1 if score units_lower bastion.temp = #last_u_lo kbt.settings run scoreboard players set #bb_u_same bastion.temp 1
execute if score #bb_inplace kbt.settings matches 1 if score #bb_u_same bastion.temp matches 0 run function bastionbuilder:internal/fast/un/clear_open
execute if score #bb_buried_same kbt.settings matches 1 unless score units_lower bastion.temp = #last_u_lo kbt.settings run function bastionbuilder:internal/fast/un/buried_partial_nr
execute if score #bb_buried_same kbt.settings matches 1 unless score #bb_clean_fixed kbt.settings matches 1 if score units_lower bastion.temp = #last_u_lo kbt.settings run function bastionbuilder:internal/fast/un/buried_partial_nr
execute if score #run_floor kbt.settings matches 2 unless score #bb_buried_same kbt.settings matches 1 run function bastionbuilder:internal/fast/un/buried_base
scoreboard players operation #last_u_lo kbt.settings = units_lower bastion.temp
execute if score units_lower bastion.temp matches 1..10 run function bastionbuilder:internal/fast/un/b_0
execute if score units_lower bastion.temp matches 11..20 run function bastionbuilder:internal/fast/un/b_1
execute if score units_lower bastion.temp matches 21..30 run function bastionbuilder:internal/fast/un/b_2
execute if score units_lower bastion.temp matches 31..40 run function bastionbuilder:internal/fast/un/b_3
execute if score units_lower bastion.temp matches 41..50 run function bastionbuilder:internal/fast/un/b_4
execute if score units_lower bastion.temp matches 51..60 run function bastionbuilder:internal/fast/un/b_5
execute if score units_lower bastion.temp matches 61..70 run function bastionbuilder:internal/fast/un/b_6
execute if score units_lower bastion.temp matches 71..80 run function bastionbuilder:internal/fast/un/b_7
execute if score units_lower bastion.temp matches 81..90 run function bastionbuilder:internal/fast/un/b_8
execute if score units_lower bastion.temp matches 91..100 run function bastionbuilder:internal/fast/un/b_9
execute if score id_piglins bastion.settings matches 1.. positioned ~ ~ ~ as @e[type=minecraft:piglin,tag=bastion_mob,dx=45,dy=23,dz=45] run scoreboard players set @s kbt.origin 7

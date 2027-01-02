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

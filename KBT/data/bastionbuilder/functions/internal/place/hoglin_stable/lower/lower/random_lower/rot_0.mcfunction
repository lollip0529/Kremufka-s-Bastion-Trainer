scoreboard players set max bastion.rng 100
function bastionbuilder:internal/utils/rng/new_int
scoreboard players operation stables_lower bastion.temp = out bastion.rng
scoreboard players operation #last_s_lo kbt.settings = stables_lower bastion.temp
execute if score #bb_inplace kbt.settings matches 1 run function bastionbuilder:internal/fast/hs/clear_flow_lava
execute if score #bb_buried_same kbt.settings matches 1 run function bastionbuilder:internal/fast/hs/clear_flow_lava
function bastionbuilder:internal/fast/hs/select
function bastionbuilder:internal/fast/hs/apply
execute if score id_piglins bastion.settings matches 1.. positioned ~ ~ ~ as @e[type=minecraft:piglin,tag=bastion_mob,dx=29,dy=23,dz=47] run scoreboard players set @s kbt.origin 7

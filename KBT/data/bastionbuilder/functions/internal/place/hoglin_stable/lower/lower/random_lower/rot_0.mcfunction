scoreboard players set max bastion.rng 100
function bastionbuilder:internal/utils/rng/new_int
scoreboard players operation stables_lower bastion.temp = out bastion.rng
scoreboard players set #bb_reuse_lower bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score stables_lower bastion.temp = #last_s_lo kbt.settings if score #bb_ov_rng bastion.temp = #bb_hs_lower_start bastion.temp run scoreboard players set #bb_reuse_lower bastion.temp 1
scoreboard players operation #bb_hs_lower_start bastion.temp = #bb_ov_rng bastion.temp
scoreboard players operation #last_s_lo kbt.settings = stables_lower bastion.temp
execute if score #bb_inplace kbt.settings matches 1 run function bastionbuilder:internal/fast/hs/clear_flow_lava
execute if score #bb_buried_same kbt.settings matches 1 run function bastionbuilder:internal/fast/hs/clear_flow_lava
# Hoglin spawn clearance can punch through three cells outside the lower templates.
execute if score #bb_buried_same kbt.settings matches 1 run fill ~3 ~2 ~47 ~3 ~2 ~47 netherrack replace minecraft:air
execute if score #bb_buried_same kbt.settings matches 1 run fill ~26 ~2 ~ ~26 ~2 ~ netherrack replace minecraft:air
execute if score #bb_buried_same kbt.settings matches 1 run fill ~26 ~14 ~ ~26 ~14 ~ netherrack replace minecraft:air
execute if score #bb_reuse_lower bastion.temp matches 1 run function bastionbuilder:internal/fast/hs/repeat
execute if score #bb_reuse_lower bastion.temp matches 0 run function bastionbuilder:internal/fast/hs/select
execute if score #bb_reuse_lower bastion.temp matches 0 run function bastionbuilder:internal/fast/hs/apply
scoreboard players operation #bb_hs_lower_end bastion.temp = #bb_ov_rng bastion.temp
execute if score id_piglins bastion.settings matches 1.. positioned ~ ~ ~ as @e[type=minecraft:piglin,tag=bastion_mob,dx=29,dy=23,dz=47] run scoreboard players set @s kbt.origin 7

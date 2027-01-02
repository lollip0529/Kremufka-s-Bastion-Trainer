execute if score #bb_reuse_lower bastion.temp matches 1 run function bastionbuilder:internal/fast/tr/repeat
execute if score #bb_reuse_lower bastion.temp matches 0 run function bastionbuilder:internal/fast/tr/select
execute if score #bb_reuse_lower bastion.temp matches 0 run function bastionbuilder:internal/fast/tr/apply
scoreboard players set #bb_reuse_ext bastion.temp 0
execute if score #bb_t_same bastion.temp matches 1 if score #bb_ov_rng bastion.temp = #bb_tr_ext_start bastion.temp if score #bb_decay_same bastion.temp matches 1 run scoreboard players set #bb_reuse_ext bastion.temp 1
scoreboard players operation #bb_tr_ext_start bastion.temp = #bb_ov_rng bastion.temp
execute if score #bb_reuse_ext bastion.temp matches 1 run function bastionbuilder:internal/fast/tr/reuse_ext
execute if score #bb_reuse_ext bastion.temp matches 0 run function bastionbuilder:internal/fast/tr/ext_dispatch
scoreboard players operation #bb_tr_ext_end bastion.temp = #bb_ov_rng bastion.temp
execute if score id_piglins bastion.settings matches 1.. positioned ~ ~ ~ as @e[type=minecraft:piglin,tag=bastion_mob,dx=37,dy=47,dz=37] run scoreboard players set @s kbt.origin 7

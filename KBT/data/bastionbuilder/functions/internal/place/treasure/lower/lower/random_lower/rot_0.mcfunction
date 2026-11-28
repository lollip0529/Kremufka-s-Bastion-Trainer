scoreboard players set max bastion.rng 100
function bastionbuilder:internal/utils/rng/new_int
scoreboard players operation treasure_lower bastion.temp = out bastion.rng
scoreboard players set #bb_t_same bastion.temp 0
execute if score #bb_clean kbt.settings matches 1 if score treasure_lower bastion.temp = #last_t_lo kbt.settings run scoreboard players set #bb_t_same bastion.temp 1
execute if score #bb_inplace kbt.settings matches 1 if score #bb_t_same bastion.temp matches 0 run function bastionbuilder:internal/fast/tr/clear_ext
execute if score #run_floor kbt.settings matches 2 unless score #bb_buried_same kbt.settings matches 1 run function bastionbuilder:internal/fast/tr/clear_ext
execute if score #bb_buried_same kbt.settings matches 1 unless score treasure_lower bastion.temp = #last_t_lo kbt.settings run function bastionbuilder:internal/fast/tr/clear_ext
execute if score #bb_buried_same kbt.settings matches 1 unless score #bb_clean_fixed kbt.settings matches 1 if score treasure_lower bastion.temp = #last_t_lo kbt.settings run function bastionbuilder:internal/fast/tr/clear_ext
scoreboard players operation #last_t_lo kbt.settings = treasure_lower bastion.temp
execute if score #run_floor kbt.settings matches 2 unless score #bb_buried_same kbt.settings matches 1 run function bastionbuilder:internal/fast/tr/buried_base
execute if score #bb_inplace kbt.settings matches 1 run function bastionbuilder:internal/fast/tr/clear_flow_lava
execute if score #bb_buried_same kbt.settings matches 1 run function bastionbuilder:internal/fast/tr/clear_flow_lava
function bastionbuilder:internal/fast/tr/shell
function bastionbuilder:internal/fast/tr/select
function bastionbuilder:internal/fast/tr/apply
function bastionbuilder:internal/fast/tr/ext_dispatch
execute if score id_piglins bastion.settings matches 1.. positioned ~ ~ ~ as @e[type=minecraft:piglin,tag=bastion_mob,dx=37,dy=47,dz=37] run scoreboard players set @s kbt.origin 7

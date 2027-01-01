data merge block ~7 ~17 ~7 {Items:[],LootTable:"minecraft:chests/bastion_other"}
data merge block ~7 ~17 ~8 {Items:[],LootTable:"minecraft:chests/bastion_other"}
data merge block ~7 ~17 ~12 {Items:[],LootTable:"minecraft:chests/bastion_other"}
function bastionbuilder:internal/fast/slot_seeds
execute if score #bb_keep_slot bastion.temp matches 0 run function bastionbuilder:internal/fast/br/ramp_r1_restore

data merge block ~3 ~13 ~9 {Items:[],LootTable:"minecraft:chests/bastion_other"}
data merge block ~12 ~3 ~13 {Items:[],LootTable:"minecraft:chests/bastion_other"}
function bastionbuilder:internal/fast/slot_seeds
execute if score #bb_keep_slot bastion.temp matches 0 run function bastionbuilder:internal/fast/hs/ramp_r2_restore

data merge block ~6 ~3 ~4 {Items:[],LootTable:"minecraft:chests/bastion_other"}
function bastionbuilder:internal/fast/slot_seeds
execute if score #bb_keep_slot bastion.temp matches 0 run function bastionbuilder:internal/fast/hs/ramp_r3_restore

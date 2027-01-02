function kbt:arena/invalidate
function kbt:arena/reset_last_slots
function bastionbuilder:internal/utils/load_settings
data remove storage kbt:share arena
scoreboard players set #bb_inplace kbt.settings 0
scoreboard players set #bb_clean kbt.settings 0
scoreboard players set #bb_clean_fixed kbt.settings 0
scoreboard players set #bb_buried_same kbt.settings 0
scoreboard players operation bridge_lava_fix bastion.settings = #bridge_lava kbt.settings
scoreboard players set #gen_target kbt.settings -1
scoreboard players set #gp_slice kbt.settings 0

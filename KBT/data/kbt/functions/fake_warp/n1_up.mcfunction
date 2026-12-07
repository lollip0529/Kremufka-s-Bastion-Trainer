scoreboard players add #fw_step_g kbt.settings 32768
scoreboard players add #fw_cand_step_t kbt.settings 2
scoreboard players add #fw_ny kbt.settings 1
scoreboard players set #fw_is_flat_or_drop kbt.settings 0
function kbt:fake_warp/candidate
scoreboard players remove #fw_step_g kbt.settings 32768
scoreboard players remove #fw_cand_step_t kbt.settings 2
scoreboard players remove #fw_ny kbt.settings 1
scoreboard players set #fw_is_flat_or_drop kbt.settings 1

function kbt:settings/click
scoreboard players add #fake_warp kbt.settings 1
execute if score #fake_warp kbt.settings matches 4.. run scoreboard players set #fake_warp kbt.settings 0
scoreboard players set #rb_pb_dirty kbt.settings 1
function kbt:settings/refresh

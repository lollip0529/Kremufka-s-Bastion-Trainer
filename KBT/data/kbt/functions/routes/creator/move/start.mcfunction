scoreboard players set #re_mode kbt.settings 1
scoreboard players set #rc_tool kbt.settings 20
function kbt:routes/creator/edit/aim
execute if score #re_allowed kbt.settings matches 1 unless data storage kbt:route_move session run function kbt:routes/creator/move/offer_all

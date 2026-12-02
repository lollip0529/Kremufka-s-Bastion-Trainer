data modify storage kbt:route_move session set value {step:5000}
data modify storage kbt:route_move session.snapshot set from storage kbt:routes draft
scoreboard players enable @s kbt.rc_move
function kbt:routes/creator/move/select_all_option

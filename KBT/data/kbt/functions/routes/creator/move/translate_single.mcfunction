data modify storage kbt:route_move candidate set from storage kbt:route_move session.choice.element
function kbt:routes/creator/move/translate_object
execute if score #mv_bounds kbt.settings matches 1 run function kbt:routes/creator/move/commit

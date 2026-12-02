data modify storage kbt:route_move candidate set from storage kbt:route_move batch.element_queue[0]
data remove storage kbt:route_move batch.element_queue[0]
execute if data storage kbt:route_move candidate.pos[2] run function kbt:routes/creator/move/translate_object
data modify storage kbt:route_move batch.stage.elements append from storage kbt:route_move candidate
execute if score #mv_bounds kbt.settings matches 1 if data storage kbt:route_move batch.element_queue[0] run function kbt:routes/creator/move/translate_element

data modify storage kbt:route_move batch.stage set from storage kbt:route_move batch.stage_queue[0]
data remove storage kbt:route_move batch.stage_queue[0]
data modify storage kbt:route_move batch.element_queue set value []
data modify storage kbt:route_move batch.element_queue set from storage kbt:route_move batch.stage.elements
data modify storage kbt:route_move batch.stage.elements set value []
execute if data storage kbt:route_move batch.element_queue[0] run function kbt:routes/creator/move/translate_element
data modify storage kbt:route_move batch.stages append from storage kbt:route_move batch.stage
execute if score #mv_bounds kbt.settings matches 1 if data storage kbt:route_move batch.stage_queue[0] run function kbt:routes/creator/move/translate_stage

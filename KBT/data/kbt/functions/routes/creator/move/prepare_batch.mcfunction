data modify storage kbt:route_move batch set value {stages:[],stage_queue:[]}
data modify storage kbt:route_move batch.stage_queue set from storage kbt:routes draft.stages
execute if data storage kbt:routes draft.start.pos[2] run function kbt:routes/creator/move/translate_start
execute if score #mv_bounds kbt.settings matches 1 if data storage kbt:routes draft.finish.pos[2] run function kbt:routes/creator/move/translate_finish
execute if score #mv_bounds kbt.settings matches 1 if data storage kbt:route_move batch.stage_queue[0] run function kbt:routes/creator/move/translate_stage

data modify storage kbt:route_move candidate set from storage kbt:routes draft.finish
function kbt:routes/creator/move/translate_object
data modify storage kbt:route_move batch.finish set from storage kbt:route_move candidate

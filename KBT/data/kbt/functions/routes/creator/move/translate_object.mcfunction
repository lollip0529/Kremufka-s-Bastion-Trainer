data modify storage kbt:route_move point set from storage kbt:route_move candidate
function kbt:routes/creator/move/translate
data modify storage kbt:route_move candidate set from storage kbt:route_move point
execute if data storage kbt:route_move candidate.area[0] run data modify storage kbt:route_move area_queue set from storage kbt:route_move candidate.area
execute if data storage kbt:route_move candidate.area[0] run data modify storage kbt:route_move area_result set value []
execute if data storage kbt:route_move candidate.area[0] run function kbt:routes/creator/move/area
execute if data storage kbt:route_move candidate.area[0] run data modify storage kbt:route_move candidate.area set from storage kbt:route_move area_result

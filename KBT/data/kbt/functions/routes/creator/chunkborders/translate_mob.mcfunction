data modify storage kbt:route_move mob set from storage kbt:route_move mob_queue[0]
data remove storage kbt:route_move mob_queue[0]
data modify storage kbt:route_move point set value {}
data modify storage kbt:route_move point.pos set from storage kbt:route_move mob.data.Pos
execute if data storage kbt:route_move point.pos[2] run function kbt:routes/creator/move/translate
execute if data storage kbt:route_move point.pos[2] run data modify storage kbt:route_move mob.data.Pos set from storage kbt:route_move point.pos
data modify storage kbt:route_practice candidate.mobs append from storage kbt:route_move mob
execute if score #mv_bounds kbt.settings matches 1 if data storage kbt:route_move mob_queue[0] run function kbt:routes/creator/chunkborders/translate_mob

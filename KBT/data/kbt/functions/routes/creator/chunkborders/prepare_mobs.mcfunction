data modify storage kbt:route_move mob_queue set from storage kbt:route_practice candidate.mobs
data modify storage kbt:route_practice candidate.mobs set value []
scoreboard players set #mv_ax kbt.settings 0
scoreboard players set #mv_ay kbt.settings 0
scoreboard players set #mv_az kbt.settings 0
function kbt:routes/creator/chunkborders/translate_mob
data remove storage kbt:route_move mob_queue
data remove storage kbt:route_move mob

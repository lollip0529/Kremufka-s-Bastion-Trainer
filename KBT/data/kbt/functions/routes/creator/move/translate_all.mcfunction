function kbt:routes/creator/move/prepare_batch
execute if score #mv_bounds kbt.settings matches 1 run function kbt:routes/creator/move/publish_all
data remove storage kbt:route_move batch

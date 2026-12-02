scoreboard players set #cb_copy_ok kbt.settings 1
function kbt:arena/mutation/begin
execute if score #cb_variant kbt.settings matches 1 run function kbt:routes/creator/chunkborders/shift_1
execute if score #cb_variant kbt.settings matches 2 run function kbt:routes/creator/chunkborders/shift_2
execute if score #cb_variant kbt.settings matches 3 run function kbt:routes/creator/chunkborders/shift_3
execute if score #cb_variant kbt.settings matches 4 run function kbt:routes/creator/chunkborders/shift_4
execute if score #cb_variant kbt.settings matches 5 run function kbt:routes/creator/chunkborders/shift_5
function kbt:arena/mutation/end
execute if score #cb_copy_ok kbt.settings matches 1 run function kbt:routes/creator/chunkborders/bind
execute unless score #cb_copy_ok kbt.settings matches 1 run function kbt:routes/creator/chunkborders/failed

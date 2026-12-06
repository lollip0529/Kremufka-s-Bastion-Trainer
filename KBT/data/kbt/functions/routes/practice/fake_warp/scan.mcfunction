data modify storage kbt:route_warp compare set from storage kbt:route_warp queue[0].key
execute store success score #rw_different kbt.settings run data modify storage kbt:route_warp compare set from storage kbt:route_warp key
execute if score #rw_different kbt.settings matches 0 run data modify storage kbt:route_warp positions set from storage kbt:route_warp queue[0].positions
execute if score #rw_different kbt.settings matches 0 run scoreboard players set #rw_found kbt.settings 1
data remove storage kbt:route_warp queue[0]
execute if score #rw_found kbt.settings matches 0 if data storage kbt:route_warp queue[0] run function kbt:routes/practice/fake_warp/scan

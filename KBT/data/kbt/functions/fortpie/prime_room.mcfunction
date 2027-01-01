# Load each chunk touched by the room and its neighbors before the arena queues lighting work.
execute store success score #fort_edge kbt.settings run forceload add ~-1 ~-1
execute if score #fort_edge kbt.settings matches 1 run forceload remove ~-1 ~-1
execute store success score #fort_edge kbt.settings run forceload add ~-1 ~8
execute if score #fort_edge kbt.settings matches 1 run forceload remove ~-1 ~8
execute store success score #fort_edge kbt.settings run forceload add ~7 ~-1
execute if score #fort_edge kbt.settings matches 1 run forceload remove ~7 ~-1
execute store success score #fort_edge kbt.settings run forceload add ~7 ~8
execute if score #fort_edge kbt.settings matches 1 run forceload remove ~7 ~8

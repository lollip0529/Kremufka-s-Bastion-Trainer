# The spawner and the marker share a ticket. The room fits in the adjoining loaded chunks.
tag @s add kbt.fort_center
execute store success score #fort_ticket kbt.settings run forceload add ~3 ~4
execute if score #fort_ticket kbt.settings matches 1 run tag @s add kbt.fort_spawner
tp @s ~3 ~ ~4 0 0

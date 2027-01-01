execute if score #ss_action kbt.settings matches 0 run data modify storage kbt:savestate entity set from storage kbt:savestate draft.entities[230]
execute unless score #ss_action kbt.settings matches 0 run data modify storage kbt:savestate entity set from storage kbt:savestate current.entities[230]
execute if score #ss_action kbt.settings matches 1 run tag @s add kbt.ss_keep
execute if score #ss_action kbt.settings matches 1 as @e[dx=127,dy=127,dz=127,tag=kbt.ss_e_230,tag=!kbt.ss_keep] run function kbt:savestate/discard_entity
execute if score #ss_action kbt.settings matches 1 run function kbt:savestate/bind_entity
execute if score #ss_action kbt.settings matches 0 run function kbt:savestate/release_entity
execute if score #ss_action kbt.settings matches 2 run function kbt:savestate/release_entity
execute if score #ss_action kbt.settings matches 3 run function kbt:savestate/hold_entity

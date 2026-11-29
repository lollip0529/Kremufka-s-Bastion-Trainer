execute if score #ss_action kbt.settings matches 0 run data modify storage kbt:savestate entity set from storage kbt:savestate draft.entities[230]
execute unless score #ss_action kbt.settings matches 0 run data modify storage kbt:savestate entity set from storage kbt:savestate current.entities[230]
execute if score #ss_action kbt.settings matches 1 run tag @e[x=936,y=128,z=936,dx=127,dy=127,dz=127,tag=kbt.ss_e_230,limit=1] add kbt.ss_keep
execute if score #ss_action kbt.settings matches 1 as @e[x=936,y=128,z=936,dx=127,dy=127,dz=127,tag=kbt.ss_e_230,tag=!kbt.ss_keep] run function kbt:savestate/discard_entity
execute if score #ss_action kbt.settings matches 1 as @e[x=936,y=128,z=936,dx=127,dy=127,dz=127,tag=kbt.ss_e_230,tag=kbt.ss_keep,limit=1] run function kbt:savestate/bind_entity
execute if score #ss_action kbt.settings matches 1 run tag @e[x=936,y=128,z=936,dx=127,dy=127,dz=127,tag=kbt.ss_keep] remove kbt.ss_keep
execute if score #ss_action kbt.settings matches 0 as @e[x=936,y=128,z=936,dx=127,dy=127,dz=127,tag=kbt.ss_e_230,limit=1] run function kbt:savestate/release_entity
execute if score #ss_action kbt.settings matches 2 as @e[x=936,y=128,z=936,dx=127,dy=127,dz=127,tag=kbt.ss_e_230,limit=1] run function kbt:savestate/release_entity
execute if score #ss_action kbt.settings matches 3 as @e[x=936,y=128,z=936,dx=127,dy=127,dz=127,tag=kbt.ss_e_230,limit=1] run function kbt:savestate/hold_entity

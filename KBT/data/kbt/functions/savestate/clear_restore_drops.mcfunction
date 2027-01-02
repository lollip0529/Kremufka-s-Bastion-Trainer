execute unless score #arena_pad kbt.settings matches 1..2 run kill @e[type=minecraft:item,tag=!kbt.ss_frozen,x=936,y=128,z=936,dx=127,dy=127,dz=127]
execute if score #arena_pad kbt.settings matches 1 run kill @e[type=minecraft:item,tag=!kbt.ss_frozen,x=1960,y=128,z=936,dx=127,dy=127,dz=127]
execute if score #arena_pad kbt.settings matches 2 run kill @e[type=minecraft:item,tag=!kbt.ss_frozen,x=1448,y=128,z=936,dx=127,dy=127,dz=127]
function kbt:savestate/clear_helper_drops

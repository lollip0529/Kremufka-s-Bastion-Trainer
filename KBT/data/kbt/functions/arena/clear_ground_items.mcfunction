execute unless score #arena_pad kbt.settings matches 1..2 in minecraft:the_nether run kill @e[type=minecraft:item,tag=!kbt.rp_start_item,x=936,y=128,z=936,dx=127,dy=127,dz=127]
execute if score #arena_pad kbt.settings matches 1 in minecraft:the_nether run kill @e[type=minecraft:item,tag=!kbt.rp_start_item,x=1960,y=128,z=936,dx=127,dy=127,dz=127]
execute if score #arena_pad kbt.settings matches 2 in minecraft:the_nether run kill @e[type=minecraft:item,tag=!kbt.rp_start_item,x=1448,y=128,z=936,dx=127,dy=127,dz=127]

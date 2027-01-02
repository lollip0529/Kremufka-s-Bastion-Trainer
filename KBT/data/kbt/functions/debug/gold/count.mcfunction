scoreboard players set #gold_ground kbt.settings 0
execute in minecraft:the_nether unless score #arena_pad kbt.settings matches 1..2 as @e[type=minecraft:item,nbt={Item:{id:"minecraft:gold_ingot"}},x=936,y=128,z=936,dx=127,dy=127,dz=127] run function kbt:debug/gold/item
execute in minecraft:the_nether if score #arena_pad kbt.settings matches 1 as @e[type=minecraft:item,nbt={Item:{id:"minecraft:gold_ingot"}},x=1960,y=128,z=936,dx=127,dy=127,dz=127] run function kbt:debug/gold/item
execute in minecraft:the_nether if score #arena_pad kbt.settings matches 2 as @e[type=minecraft:item,nbt={Item:{id:"minecraft:gold_ingot"}},x=1448,y=128,z=936,dx=127,dy=127,dz=127] run function kbt:debug/gold/item

setblock ~ ~ ~-2 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-13,integrity:0.01f,name:"bastionbuilder:fast/hs/sw/sw1_ov0"}
execute positioned ~ ~ ~-2 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~1 ~-2 redstone_block
fill ~ ~ ~-2 ~ ~1 ~-2 air
setblock ~ ~ ~-2 structure_block{mode:"LOAD",rotation:"NONE",posX:1,posY:5,posZ:-13,integrity:0.5f,name:"bastionbuilder:fast/hs/sw/sw1_ov1"}
execute positioned ~ ~ ~-2 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~1 ~-2 redstone_block
fill ~ ~ ~-2 ~ ~1 ~-2 air

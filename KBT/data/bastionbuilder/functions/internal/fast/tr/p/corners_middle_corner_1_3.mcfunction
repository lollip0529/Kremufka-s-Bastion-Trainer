setblock ~ ~ ~-4 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/tr/p/corners_middle_corner_1_3"}
setblock ~ ~1 ~-4 redstone_block
setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:5,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/corners_middle_corner_1_3"}
function bastionbuilder:internal/fast/seed_sb
setblock ~ ~1 ~ redstone_block
fill ~ ~ ~ ~ ~1 ~ air

data merge block ~4 ~50 ~-27 {Items:[],LootTable:"minecraft:chests/bastion_other"}
data merge block ~5 ~50 ~-27 {Items:[],LootTable:"minecraft:chests/bastion_other"}
data merge block ~17 ~50 ~-23 {Items:[],LootTable:"minecraft:chests/bastion_other"}
data merge block ~19 ~50 ~-25 {Items:[],LootTable:"minecraft:chests/bastion_other"}
setblock ~-2 ~52 ~-32 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/tr/upper_hi_ar"}
setblock ~-2 ~53 ~-32 redstone_block
setblock ~-2 ~45 ~-27 structure_block{mode:"LOAD",rotation:"NONE",posX:11,posY:0,posZ:3,name:"bastionbuilder:fast/tr/upper_hi_gr"}
setblock ~-2 ~46 ~-27 redstone_block
fill ~-2 ~45 ~-27 ~-2 ~46 ~-27 air
setblock ~-2 ~45 ~-27 structure_block{mode:"LOAD",rotation:"NONE",posX:11,posY:0,posZ:3,integrity:0.01f,name:"bastionbuilder:fast/tr/upper_hi_ov0"}
execute positioned ~-2 ~45 ~-27 run function bastionbuilder:internal/fast/seed_sb
setblock ~-2 ~46 ~-27 redstone_block
fill ~-2 ~45 ~-27 ~-2 ~46 ~-27 air
setblock ~-2 ~45 ~-27 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:7,posZ:-5,integrity:0.0275f,name:"bastionbuilder:fast/tr/upper_hi_ov1"}
execute if score #t_decay kbt.settings matches 2 run data modify block ~-2 ~45 ~-27 integrity set value 0.0550f
execute positioned ~-2 ~45 ~-27 run function bastionbuilder:internal/fast/seed_sb
execute unless score #t_decay kbt.settings matches 0 run setblock ~-2 ~46 ~-27 redstone_block
fill ~-2 ~45 ~-27 ~-2 ~46 ~-27 air
setblock ~-2 ~45 ~-27 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:8,posZ:-5,integrity:0.028f,name:"bastionbuilder:fast/tr/upper_hi_ov2"}
execute if score #t_decay kbt.settings matches 2 run data modify block ~-2 ~45 ~-27 integrity set value 0.056f
execute positioned ~-2 ~45 ~-27 run function bastionbuilder:internal/fast/seed_sb
execute unless score #t_decay kbt.settings matches 0 run setblock ~-2 ~46 ~-27 redstone_block
fill ~-2 ~45 ~-27 ~-2 ~46 ~-27 air
setblock ~-2 ~45 ~-27 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:9,posZ:-5,integrity:0.0285f,name:"bastionbuilder:fast/tr/upper_hi_ov3"}
execute if score #t_decay kbt.settings matches 2 run data modify block ~-2 ~45 ~-27 integrity set value 0.0570f
execute positioned ~-2 ~45 ~-27 run function bastionbuilder:internal/fast/seed_sb
execute unless score #t_decay kbt.settings matches 0 run setblock ~-2 ~46 ~-27 redstone_block
fill ~-2 ~45 ~-27 ~-2 ~46 ~-27 air
setblock ~-2 ~45 ~-27 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:10,posZ:-5,integrity:0.029f,name:"bastionbuilder:fast/tr/upper_hi_ov4"}
execute if score #t_decay kbt.settings matches 2 run data modify block ~-2 ~45 ~-27 integrity set value 0.058f
execute positioned ~-2 ~45 ~-27 run function bastionbuilder:internal/fast/seed_sb
execute unless score #t_decay kbt.settings matches 0 run setblock ~-2 ~46 ~-27 redstone_block
fill ~-2 ~45 ~-27 ~-2 ~46 ~-27 air
setblock ~-2 ~45 ~-27 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:11,posZ:-5,integrity:0.0295f,name:"bastionbuilder:fast/tr/upper_hi_ov5"}
execute if score #t_decay kbt.settings matches 2 run data modify block ~-2 ~45 ~-27 integrity set value 0.0590f
execute positioned ~-2 ~45 ~-27 run function bastionbuilder:internal/fast/seed_sb
execute unless score #t_decay kbt.settings matches 0 run setblock ~-2 ~46 ~-27 redstone_block
fill ~-2 ~45 ~-27 ~-2 ~46 ~-27 air
setblock ~-2 ~45 ~-27 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:12,posZ:-5,integrity:0.03f,name:"bastionbuilder:fast/tr/upper_hi_ov6"}
execute if score #t_decay kbt.settings matches 2 run data modify block ~-2 ~45 ~-27 integrity set value 0.06f
execute positioned ~-2 ~45 ~-27 run function bastionbuilder:internal/fast/seed_sb
execute unless score #t_decay kbt.settings matches 0 run setblock ~-2 ~46 ~-27 redstone_block
fill ~-2 ~45 ~-27 ~-2 ~46 ~-27 air
setblock ~-2 ~45 ~-27 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:13,posZ:-5,integrity:0.0305f,name:"bastionbuilder:fast/tr/upper_hi_ov7"}
execute if score #t_decay kbt.settings matches 2 run data modify block ~-2 ~45 ~-27 integrity set value 0.0610f
execute positioned ~-2 ~45 ~-27 run function bastionbuilder:internal/fast/seed_sb
execute unless score #t_decay kbt.settings matches 0 run setblock ~-2 ~46 ~-27 redstone_block
fill ~-2 ~45 ~-27 ~-2 ~46 ~-27 air
setblock ~-2 ~45 ~-27 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:14,posZ:-5,integrity:0.031f,name:"bastionbuilder:fast/tr/upper_hi_ov8"}
execute if score #t_decay kbt.settings matches 2 run data modify block ~-2 ~45 ~-27 integrity set value 0.062f
execute positioned ~-2 ~45 ~-27 run function bastionbuilder:internal/fast/seed_sb
execute unless score #t_decay kbt.settings matches 0 run setblock ~-2 ~46 ~-27 redstone_block
fill ~-2 ~45 ~-27 ~-2 ~46 ~-27 air
setblock ~-2 ~45 ~-27 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:15,posZ:-5,integrity:0.0315f,name:"bastionbuilder:fast/tr/upper_hi_ov9"}
execute if score #t_decay kbt.settings matches 2 run data modify block ~-2 ~45 ~-27 integrity set value 0.0630f
execute positioned ~-2 ~45 ~-27 run function bastionbuilder:internal/fast/seed_sb
execute unless score #t_decay kbt.settings matches 0 run setblock ~-2 ~46 ~-27 redstone_block
fill ~-2 ~45 ~-27 ~-2 ~46 ~-27 air
setblock ~-2 ~45 ~-27 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:16,posZ:-5,integrity:0.032f,name:"bastionbuilder:fast/tr/upper_hi_ov10"}
execute if score #t_decay kbt.settings matches 2 run data modify block ~-2 ~45 ~-27 integrity set value 0.064f
execute positioned ~-2 ~45 ~-27 run function bastionbuilder:internal/fast/seed_sb
execute unless score #t_decay kbt.settings matches 0 run setblock ~-2 ~46 ~-27 redstone_block
fill ~-2 ~45 ~-27 ~-2 ~46 ~-27 air
setblock ~-2 ~45 ~-27 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:17,posZ:-5,integrity:0.0325f,name:"bastionbuilder:fast/tr/upper_hi_ov11"}
execute if score #t_decay kbt.settings matches 2 run data modify block ~-2 ~45 ~-27 integrity set value 0.0650f
execute positioned ~-2 ~45 ~-27 run function bastionbuilder:internal/fast/seed_sb
execute unless score #t_decay kbt.settings matches 0 run setblock ~-2 ~46 ~-27 redstone_block
fill ~-2 ~45 ~-27 ~-2 ~46 ~-27 air
setblock ~-2 ~45 ~-27 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:18,posZ:-5,integrity:0.033f,name:"bastionbuilder:fast/tr/upper_hi_ov12"}
execute if score #t_decay kbt.settings matches 2 run data modify block ~-2 ~45 ~-27 integrity set value 0.066f
execute positioned ~-2 ~45 ~-27 run function bastionbuilder:internal/fast/seed_sb
execute unless score #t_decay kbt.settings matches 0 run setblock ~-2 ~46 ~-27 redstone_block
fill ~-2 ~45 ~-27 ~-2 ~46 ~-27 air
setblock ~-2 ~45 ~-27 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:19,posZ:-5,integrity:0.0335f,name:"bastionbuilder:fast/tr/upper_hi_ov13"}
execute if score #t_decay kbt.settings matches 2 run data modify block ~-2 ~45 ~-27 integrity set value 0.0670f
execute positioned ~-2 ~45 ~-27 run function bastionbuilder:internal/fast/seed_sb
execute unless score #t_decay kbt.settings matches 0 run setblock ~-2 ~46 ~-27 redstone_block
fill ~-2 ~45 ~-27 ~-2 ~46 ~-27 air
setblock ~-2 ~45 ~-27 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:20,posZ:-5,integrity:0.034f,name:"bastionbuilder:fast/tr/upper_hi_ov14"}
execute if score #t_decay kbt.settings matches 2 run data modify block ~-2 ~45 ~-27 integrity set value 0.068f
execute positioned ~-2 ~45 ~-27 run function bastionbuilder:internal/fast/seed_sb
execute unless score #t_decay kbt.settings matches 0 run setblock ~-2 ~46 ~-27 redstone_block
fill ~-2 ~45 ~-27 ~-2 ~46 ~-27 air
setblock ~-2 ~45 ~-27 structure_block{mode:"LOAD",rotation:"NONE",posX:14,posY:21,posZ:-3,integrity:0.0345f,name:"bastionbuilder:fast/tr/upper_hi_ov15"}
execute if score #t_decay kbt.settings matches 2 run data modify block ~-2 ~45 ~-27 integrity set value 0.0690f
execute positioned ~-2 ~45 ~-27 run function bastionbuilder:internal/fast/seed_sb
execute unless score #t_decay kbt.settings matches 0 run setblock ~-2 ~46 ~-27 redstone_block
fill ~-2 ~45 ~-27 ~-2 ~46 ~-27 polished_blackstone_bricks

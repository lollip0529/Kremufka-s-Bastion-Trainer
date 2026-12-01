execute if score treasure_wall bastion.settings matches -1 run scoreboard players set max bastion.rng 100
execute if score treasure_wall bastion.settings matches 0 run scoreboard players set max bastion.rng 37
execute if score treasure_wall bastion.settings matches 1 run scoreboard players set max bastion.rng 30
execute if score treasure_wall bastion.settings matches 2 run scoreboard players set max bastion.rng 33
function bastionbuilder:internal/utils/rng/new_int
scoreboard players operation #bb_wall_pick bastion.temp = out bastion.rng
execute if score treasure_wall bastion.settings matches -1 run scoreboard players operation treasure_lower bastion.temp = #bb_wall_pick bastion.temp
execute if score treasure_wall bastion.settings matches 0 run function bastionbuilder:internal/fast/tr/wall_0_pick
execute if score treasure_wall bastion.settings matches 1 run function bastionbuilder:internal/fast/tr/wall_1_pick
execute if score treasure_wall bastion.settings matches 2 run function bastionbuilder:internal/fast/tr/wall_2_pick
execute if score treasure_lower bastion.temp matches 1..10 run function kbt:arena/generator/lower/treasure/rot_180/group_0
execute if score treasure_lower bastion.temp matches 11..20 run function kbt:arena/generator/lower/treasure/rot_180/group_1
execute if score treasure_lower bastion.temp matches 21..30 run function kbt:arena/generator/lower/treasure/rot_180/group_2
execute if score treasure_lower bastion.temp matches 31..40 run function kbt:arena/generator/lower/treasure/rot_180/group_3
execute if score treasure_lower bastion.temp matches 41..50 run function kbt:arena/generator/lower/treasure/rot_180/group_4
execute if score treasure_lower bastion.temp matches 51..60 run function kbt:arena/generator/lower/treasure/rot_180/group_5
execute if score treasure_lower bastion.temp matches 61..70 run function kbt:arena/generator/lower/treasure/rot_180/group_6
execute if score treasure_lower bastion.temp matches 71..80 run function kbt:arena/generator/lower/treasure/rot_180/group_7
execute if score treasure_lower bastion.temp matches 81..90 run function kbt:arena/generator/lower/treasure/rot_180/group_8
execute if score treasure_lower bastion.temp matches 91..100 run function kbt:arena/generator/lower/treasure/rot_180/group_9

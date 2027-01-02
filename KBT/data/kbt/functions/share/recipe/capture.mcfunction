data modify storage kbt:share arena set value {schema:1,rotation:1}
execute store result storage kbt:share arena.seed int 1 run scoreboard players get current bastion.rng
execute if score bastion_type bastion.temp matches 1 run data modify storage kbt:share arena.bastion set value 0
execute if score bastion_type bastion.temp matches 3 run data modify storage kbt:share arena.bastion set value 1
execute if score bastion_type bastion.temp matches 4 run data modify storage kbt:share arena.bastion set value 2
execute if score #gen_shift kbt.settings matches 1..4 run data modify storage kbt:share arena.bastion_shift set value 1b
execute if score bastion_type bastion.temp matches 1 if score #gen_shift kbt.settings matches 2..3 run data modify storage kbt:share arena.bridge_z_shift set value 1b
execute if score bastion_type bastion.temp matches 1 if score #gen_shift kbt.settings matches 3 run data modify storage kbt:share arena.bridge_x_shift set value 1b
execute if score bastion_type bastion.temp matches 2 if score #gen_shift kbt.settings matches 3 run data modify storage kbt:share arena.stables_shift set value 1b
execute if score bastion_type bastion.temp matches 3 if score #gen_shift kbt.settings matches 4 run data modify storage kbt:share arena.treasure_shift set value 1b
execute if score bastion_type bastion.temp matches 2 run data modify storage kbt:share arena.bastion set value 3
execute store result storage kbt:share arena.gold int 1 run scoreboard players get #gold kbt.settings
execute store result storage kbt:share arena.hoglins int 1 run scoreboard players get #hoglins kbt.settings
execute store result storage kbt:share arena.floor int 1 run scoreboard players get #run_floor kbt.settings
execute store result storage kbt:share arena.bridge_left int 1 run scoreboard players get bridge_left_rampart bastion.settings
execute if data storage kbt:share arena{bridge_left:-1} run data modify storage kbt:share arena.bridge_left set value 2
execute store result storage kbt:share arena.bridge_right int 1 run scoreboard players get bridge_right_rampart bastion.settings
execute if data storage kbt:share arena{bridge_right:-1} run data modify storage kbt:share arena.bridge_right set value 2
execute store result storage kbt:share arena.h_left int 1 run scoreboard players get units_left_rampart bastion.settings
execute if data storage kbt:share arena{h_left:-1} run data modify storage kbt:share arena.h_left set value 3
execute store result storage kbt:share arena.s_left_gap int 1 run scoreboard players get stables_left_gap bastion.settings
execute if data storage kbt:share arena{s_left_gap:-1} run data modify storage kbt:share arena.s_left_gap set value 2
execute store result storage kbt:share arena.s_right_gap int 1 run scoreboard players get stables_right_gap bastion.settings
execute if data storage kbt:share arena{s_right_gap:-1} run data modify storage kbt:share arena.s_right_gap set value 2
execute store result storage kbt:share arena.s_left_ramp int 1 run scoreboard players get stables_left_rampart bastion.settings
execute if data storage kbt:share arena{s_left_ramp:-1} run data modify storage kbt:share arena.s_left_ramp set value 3
execute store result storage kbt:share arena.s_mid_ramp int 1 run scoreboard players get stables_middle_rampart bastion.settings
execute if data storage kbt:share arena{s_mid_ramp:-1} run data modify storage kbt:share arena.s_mid_ramp set value 3
execute store result storage kbt:share arena.s_right_ramp int 1 run scoreboard players get stables_right_rampart bastion.settings
execute if data storage kbt:share arena{s_right_ramp:-1} run data modify storage kbt:share arena.s_right_ramp set value 3
execute store result storage kbt:share arena.t_center int 1 run scoreboard players get treasure_center bastion.settings
execute if data storage kbt:share arena{t_center:-1} run data modify storage kbt:share arena.t_center set value 4
execute store result storage kbt:share arena.t_spawner int 1 run scoreboard players get #t_spawner kbt.settings
execute store result storage kbt:share arena.t_wall int 1 run scoreboard players get #t_wall kbt.settings
execute store result storage kbt:share arena.bridge_lava int 1 run scoreboard players get #bridge_lava kbt.settings
execute if data storage kbt:share arena{bastion:2} if score #run_housing_lava kbt.settings matches 1 run data modify storage kbt:share arena.housing_lava set value 1
execute if data storage kbt:share arena{bastion:2} if score #housing_center kbt.settings matches 1..3 store result storage kbt:share arena.housing_center int 1 run scoreboard players get #housing_center kbt.settings
execute if data storage kbt:share arena{bastion:1} if score #t_left_wall kbt.settings matches 0..3 store result storage kbt:share arena.t_left_wall int 1 run scoreboard players get #t_left_wall kbt.settings
execute if data storage kbt:share arena{bastion:1} if score #t_back_wall kbt.settings matches 0..3 store result storage kbt:share arena.t_back_wall int 1 run scoreboard players get #t_back_wall kbt.settings
execute if data storage kbt:share arena{bastion:1} if score #t_decay kbt.settings matches 0..2 store result storage kbt:share arena.t_decay int 1 run scoreboard players get #t_decay kbt.settings
execute if data storage kbt:share arena{bastion:1} if score #t_right_wall kbt.settings matches 0..3 store result storage kbt:share arena.t_right_wall int 1 run scoreboard players get #t_right_wall kbt.settings

execute unless score #gp_replay kbt.settings matches 1 if score #floor kbt.settings matches 1 run scoreboard players set #gp_lava_asked kbt.settings 1
execute unless score #gp_replay kbt.settings matches 1 if score #floor kbt.settings matches 3 run scoreboard players set #gp_lava_asked kbt.settings 1
execute unless score #gp_replay kbt.settings matches 1 if score #ps_random kbt.settings matches 1 run scoreboard players set #gp_lava_asked kbt.settings 1
execute if score #gp_replay kbt.settings matches 1 if data storage kbt:general_practice scenario{pad:2b} run scoreboard players set #gp_lava_asked kbt.settings 1
execute if score #gp_lava_asked kbt.settings matches 1 unless score #gp_lava_forced kbt.settings matches 1 unless score #lava_owned kbt.settings matches 1 unless data storage kbt:lava {prefilled:1b} run function kbt:arena/pad/lava/reserve
scoreboard players operation #gp_lava_forced kbt.settings = #gp_lava_asked kbt.settings
execute if score #gp_lava_asked kbt.settings matches 1 run function kbt:arena/pad/lava/check_chunks
execute if score #gp_lava_asked kbt.settings matches 1 run scoreboard players operation #gp_lava_ready kbt.settings = #rc_loaded kbt.settings

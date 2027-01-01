execute unless score #gp_replay kbt.settings matches 1 if score #floor kbt.settings matches 2..3 run scoreboard players set #gp_pad_asked kbt.settings 1
execute unless score #gp_replay kbt.settings matches 1 if score #ps_random kbt.settings matches 1 run scoreboard players set #gp_pad_asked kbt.settings 1
execute if score #gp_replay kbt.settings matches 1 if data storage kbt:general_practice scenario{pad:1b} run scoreboard players set #gp_pad_asked kbt.settings 1
execute if score #gp_pad_asked kbt.settings matches 1 unless score #gp_pad_forced kbt.settings matches 1 unless score #pad_owned kbt.settings matches 1 unless data storage kbt:buried {prefilled:1b} store result score #pad_tickets kbt.settings run forceload add 1960 936 2087 1063
scoreboard players operation #gp_pad_forced kbt.settings = #gp_pad_asked kbt.settings
execute if score #gp_pad_asked kbt.settings matches 1 run function kbt:arena/pad/check_chunks
execute if score #gp_pad_asked kbt.settings matches 1 run scoreboard players operation #gp_pad_ready kbt.settings = #rc_loaded kbt.settings

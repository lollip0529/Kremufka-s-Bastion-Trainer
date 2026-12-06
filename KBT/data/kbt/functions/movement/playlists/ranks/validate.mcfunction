scoreboard players set #rc_rank_previous kbt.settings 8640001
scoreboard players set #rc_rank_check kbt.settings 0
execute store result score #rc_rank_check kbt.settings run data get storage kbt:rank_editor proposed.iron
execute if score #rc_rank_check kbt.settings matches 1.. if score #rc_rank_check kbt.settings >= #rc_rank_previous kbt.settings run scoreboard players set #rc_rank_valid kbt.settings 0
execute if score #rc_rank_check kbt.settings matches 1.. run scoreboard players operation #rc_rank_previous kbt.settings = #rc_rank_check kbt.settings
scoreboard players set #rc_rank_check kbt.settings 0
execute store result score #rc_rank_check kbt.settings run data get storage kbt:rank_editor proposed.gold
execute if score #rc_rank_check kbt.settings matches 1.. if score #rc_rank_check kbt.settings >= #rc_rank_previous kbt.settings run scoreboard players set #rc_rank_valid kbt.settings 0
execute if score #rc_rank_check kbt.settings matches 1.. run scoreboard players operation #rc_rank_previous kbt.settings = #rc_rank_check kbt.settings
scoreboard players set #rc_rank_check kbt.settings 0
execute store result score #rc_rank_check kbt.settings run data get storage kbt:rank_editor proposed.emerald
execute if score #rc_rank_check kbt.settings matches 1.. if score #rc_rank_check kbt.settings >= #rc_rank_previous kbt.settings run scoreboard players set #rc_rank_valid kbt.settings 0
execute if score #rc_rank_check kbt.settings matches 1.. run scoreboard players operation #rc_rank_previous kbt.settings = #rc_rank_check kbt.settings
scoreboard players set #rc_rank_check kbt.settings 0
execute store result score #rc_rank_check kbt.settings run data get storage kbt:rank_editor proposed.diamond
execute if score #rc_rank_check kbt.settings matches 1.. if score #rc_rank_check kbt.settings >= #rc_rank_previous kbt.settings run scoreboard players set #rc_rank_valid kbt.settings 0
execute if score #rc_rank_check kbt.settings matches 1.. run scoreboard players operation #rc_rank_previous kbt.settings = #rc_rank_check kbt.settings
scoreboard players set #rc_rank_check kbt.settings 0
execute store result score #rc_rank_check kbt.settings run data get storage kbt:rank_editor proposed.netherite
execute if score #rc_rank_check kbt.settings matches 1.. if score #rc_rank_check kbt.settings >= #rc_rank_previous kbt.settings run scoreboard players set #rc_rank_valid kbt.settings 0
execute if score #rc_rank_check kbt.settings matches 1.. run scoreboard players operation #rc_rank_previous kbt.settings = #rc_rank_check kbt.settings
scoreboard players set #rc_rank_check kbt.settings 0
execute store result score #rc_rank_check kbt.settings run data get storage kbt:rank_editor proposed.tas
execute if score #rc_rank_check kbt.settings matches 1.. if score #rc_rank_check kbt.settings >= #rc_rank_previous kbt.settings run scoreboard players set #rc_rank_valid kbt.settings 0
execute if score #rc_rank_check kbt.settings matches 1.. run scoreboard players operation #rc_rank_previous kbt.settings = #rc_rank_check kbt.settings

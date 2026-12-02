scoreboard players set #cb_variant kbt.settings 0
execute if data storage kbt:routes draft{bastion:0} run scoreboard players set #cb_variant kbt.settings 1
execute if data storage kbt:routes draft{bastion:1} run scoreboard players set #cb_variant kbt.settings 2
execute if data storage kbt:routes draft{bastion:2} run scoreboard players set #cb_variant kbt.settings 3
execute if data storage kbt:routes draft{bastion:3} run scoreboard players set #cb_variant kbt.settings 1
execute if data storage kbt:routes draft{bastion:2} if data storage kbt:routes draft.recipe{housing_shift:1b} run scoreboard players set #cb_variant kbt.settings 0
execute if data storage kbt:routes draft.recipe{bastion_shift:1b} run function kbt:routes/creator/chunkborders/select_previous_offset
execute if data storage kbt:routes draft.layout{chunkborders_fixed:1b} run scoreboard players set #cb_variant kbt.settings 0
execute if score #cb_variant kbt.settings matches 0 run tellraw @s {"text":"This layout already uses the current chunk alignment.","color":"yellow"}
execute if score #cb_variant kbt.settings matches 1..5 run function kbt:routes/creator/chunkborders/prepare

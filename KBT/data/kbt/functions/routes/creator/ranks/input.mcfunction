scoreboard players operation #rc_rank_action kbt.settings = @s kbt.rc_rank
scoreboard players set @s kbt.rc_rank 0
execute if score #rc_rank_action kbt.settings matches 1 run function kbt:routes/creator/ranks/toggle
execute if score #rc_rank_action kbt.settings matches 2..7 run function kbt:routes/creator/ranks/select
execute if score #rc_rank_action kbt.settings matches 8 run scoreboard players set @s kbt.rc_tier 0
execute if score #rc_rank_action kbt.settings matches 8 run function kbt:routes/creator/menu
execute if score #rc_rank_action kbt.settings matches 10..13 if score @s kbt.rc_tier matches 1..6 run function kbt:routes/creator/ranks/adjust

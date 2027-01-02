scoreboard players set #ss_can_play kbt.settings 1
execute if score #ss_archive_job kbt.settings matches 1.. run scoreboard players set #ss_can_play kbt.settings 0
execute if score #gp_loading kbt.settings matches 1.. run scoreboard players set #ss_can_play kbt.settings 0
execute if score #rp_job kbt.settings matches 1.. run scoreboard players set #ss_can_play kbt.settings 0
execute if score #rp_active kbt.settings matches 1 run scoreboard players set #ss_can_play kbt.settings 0
execute if score #rc_generating kbt.settings matches 1 run scoreboard players set #ss_can_play kbt.settings 0
execute if score #lava_wait kbt.settings matches 1.. run scoreboard players set #ss_can_play kbt.settings 0
execute if score #cs_job kbt.settings matches 1..2 run scoreboard players set #ss_can_play kbt.settings 0
execute if score #sh_booth kbt.settings matches 1.. run scoreboard players set #ss_can_play kbt.settings 0
execute if score #sh_work kbt.settings matches 1 run scoreboard players set #ss_can_play kbt.settings 0
execute if score #sh_active kbt.settings matches 1.. run scoreboard players set #ss_can_play kbt.settings 0
execute if score #ss_wait kbt.settings matches 1 run scoreboard players set #ss_can_play kbt.settings 0
execute if entity @a[predicate=kbt:in_nether,x=936,y=128,z=936,dx=127,dy=127,dz=127] run scoreboard players set #ss_can_play kbt.settings 0
execute if score #pad_owned kbt.settings matches 1 if entity @a[predicate=kbt:in_nether,x=1960,y=128,z=936,dx=127,dy=127,dz=127] run scoreboard players set #ss_can_play kbt.settings 0
execute if score #lava_owned kbt.settings matches 1 if entity @a[predicate=kbt:in_nether,x=1448,y=128,z=936,dx=127,dy=127,dz=127] run scoreboard players set #ss_can_play kbt.settings 0
execute unless score #pad_owned kbt.settings matches 1 if data storage kbt:savestate_library pending{pad:1b} run scoreboard players set #ss_can_play kbt.settings 0
execute unless score #lava_owned kbt.settings matches 1 if data storage kbt:savestate_library pending{pad:2b} run scoreboard players set #ss_can_play kbt.settings 0
execute in minecraft:the_nether unless block 1004 255 -1007 minecraft:air run scoreboard players set #ss_can_play kbt.settings 0
execute in minecraft:the_nether unless block 1004 254 -1007 minecraft:air run scoreboard players set #ss_can_play kbt.settings 0
execute in minecraft:the_nether unless block 1005 254 -1007 minecraft:air run scoreboard players set #ss_can_play kbt.settings 0
execute in minecraft:the_nether unless block 1005 255 -1007 minecraft:air run scoreboard players set #ss_can_play kbt.settings 0
execute if score #ss_can_play kbt.settings matches 1 in minecraft:the_nether run function kbt:routes/setup/check_chunks
execute if score #ss_can_play kbt.settings matches 1 if score #pad_owned kbt.settings matches 1 if score #rc_loaded kbt.settings matches 1 in minecraft:the_nether run function kbt:arena/pad/check_chunks
execute if score #ss_can_play kbt.settings matches 1 if score #lava_owned kbt.settings matches 1 if score #rc_loaded kbt.settings matches 1 in minecraft:the_nether run function kbt:arena/pad/lava/check_chunks
execute unless score #rc_loaded kbt.settings matches 1 run scoreboard players set #ss_can_play kbt.settings 0
execute if score #ss_can_play kbt.settings matches 0 run tellraw @s {"text":"The arena is busy or loading. Try starting the savestate again once it is free.","color":"yellow"}

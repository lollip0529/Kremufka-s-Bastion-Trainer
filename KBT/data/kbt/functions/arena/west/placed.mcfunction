execute unless score #placed_bounded kbt.settings matches 1 run scoreboard players set #west_watch kbt.settings 0
execute unless entity @s[gamemode=survival,scores={kbt.run=1..2,kbt.gp_timer=1..2,kbt.hp=1..},predicate=kbt:arena_supplies] run scoreboard players set #west_watch kbt.settings 0
execute unless score #buried_max_x kbt.settings matches 936..971 run scoreboard players set #west_watch kbt.settings 0
execute if score #west_watch kbt.settings matches 1 run scoreboard players set #west_watch kbt.settings 2

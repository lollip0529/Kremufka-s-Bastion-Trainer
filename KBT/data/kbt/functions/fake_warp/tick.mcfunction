execute if score #gp_loading kbt.settings matches 4 run function kbt:practice/loading/check_owner
execute if score #rp_warp_wait kbt.settings matches 1 run function kbt:routes/practice/fake_warp/check_owner
execute if score #fw_active kbt.settings matches 1 if score #fw_state kbt.settings matches 1..2 unless entity @e[type=#kbt:fake_warp/mobs,tag=kbt.fw_current] run function kbt:fake_warp/lost_mob
execute if score #fw_active kbt.settings matches 1 run scoreboard players add #fw_clock kbt.settings 1
execute if score #fw_active kbt.settings matches 1 if score #fw_clock kbt.settings matches 2401.. run tellraw @a[tag=kbt.gp_loading] {"text":"Fake Tick Warp timed out; preparation cancelled.","color":"red"}
execute if score #fw_active kbt.settings matches 1 if score #fw_clock kbt.settings matches 2401.. run tellraw @a[tag=kbt.fw_owner] {"text":"Fake Tick Warp timed out; preparation cancelled.","color":"red"}
execute if score #fw_active kbt.settings matches 1 if score #fw_clock kbt.settings matches 2401.. unless score #fw_context kbt.settings matches 1 run function kbt:practice/loading/cancel
execute if score #fw_active kbt.settings matches 1 if score #fw_clock kbt.settings matches 2401.. if score #fw_context kbt.settings matches 1 run function kbt:fake_warp/cancel
execute if score #fw_active kbt.settings matches 1 if score #fw_clock kbt.settings matches ..2400 run schedule function kbt:fake_warp/tick 1t replace
execute if score #fw_active kbt.settings matches 1 if score #fw_ready kbt.settings matches 0 run function kbt:fake_warp/check_ready
execute if score #fw_active kbt.settings matches 1 run function kbt:fake_warp/batch
execute if score #fw_active kbt.settings matches 1 run title @a[tag=kbt.gp_loading] actionbar [{"text":"Preparing mobs | ","color":"gold"},{"score":{"name":"#fw_done","objective":"kbt.settings"},"color":"aqua"},{"text":" / ","color":"gray"},{"score":{"name":"#fw_total","objective":"kbt.settings"},"color":"aqua"}]
execute if score #fw_active kbt.settings matches 1 run title @a[tag=kbt.fw_owner] actionbar [{"text":"Preparing mobs | ","color":"gold"},{"score":{"name":"#fw_done","objective":"kbt.settings"},"color":"aqua"},{"text":" / ","color":"gray"},{"score":{"name":"#fw_total","objective":"kbt.settings"},"color":"aqua"}]

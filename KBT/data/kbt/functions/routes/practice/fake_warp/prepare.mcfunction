execute unless score #rp_run_warp kbt.settings matches 0..3 run scoreboard players set #rp_run_warp kbt.settings 0
execute unless score #rp_run_warp kbt.settings matches 1..3 run function kbt:routes/practice/fake_warp/resume
execute if score #rp_run_warp kbt.settings matches 1..3 run function kbt:routes/practice/fake_warp/key

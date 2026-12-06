scoreboard players set #rw_owner_valid kbt.settings 0
execute if entity @a[tag=kbt.fw_owner,predicate=kbt:in_nether,scores={kbt.hp=1..}] unless score #rp_job kbt.settings matches 1.. unless score #rc_generating kbt.settings matches 1 run scoreboard players set #rw_owner_valid kbt.settings 1
execute if score #rw_owner_valid kbt.settings matches 0 run function kbt:fake_warp/cancel

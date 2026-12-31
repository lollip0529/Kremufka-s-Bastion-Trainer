function kbt:share/batch/init
scoreboard players set #batch_ready_wait kbt.settings 0
schedule function kbt:share/batch/run 1t replace

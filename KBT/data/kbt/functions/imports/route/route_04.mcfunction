execute if score #ki_phase kbt.settings matches 1 run scoreboard players set #ki_slot_ok kbt.settings 0
execute if score #ki_phase kbt.settings matches 1 run function kbt:imports/content/15293687-418a-47a7-b5d7-53557e050d2d/register
execute if score #ki_phase kbt.settings matches 1 unless score #ki_slot_ok kbt.settings matches 1 run function kbt:imports/reject_payload
execute if score #ki_phase kbt.settings matches 2 if score #rp_copy kbt.settings matches 0 if data storage kbt:route_practice job_record{import_key:"15293687-418a-47a7-b5d7-53557e050d2d"} run function kbt:imports/content/15293687-418a-47a7-b5d7-53557e050d2d/dispatch

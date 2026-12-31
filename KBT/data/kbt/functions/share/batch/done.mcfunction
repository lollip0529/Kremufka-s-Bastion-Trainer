data modify storage kbt:route_batch state.done set value 1b
data modify storage kbt:route_batch state.active set value 0b
tag @a remove kbt.batch_owner
execute if data storage kbt:release v1_pending run data modify storage kbt:release v1_installed set value 1b
data remove storage kbt:release v1_pending
function kbt:routes/builtin/promote_batch
function kbt:release/v1/dedupe_lgap
tellraw @a [{"text":"Batch import completed: ","color":"green"},{"score":{"name":"#batch_count","objective":"kbt.settings"}},{"text":" files processed. Find them in Built-in routes."}]

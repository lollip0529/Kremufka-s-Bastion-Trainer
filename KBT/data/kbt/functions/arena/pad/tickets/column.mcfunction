scoreboard players set #pad_rows kbt.settings 9
function kbt:arena/pad/tickets/chunk
scoreboard players remove #pad_columns kbt.settings 1
execute if score #pad_columns kbt.settings matches 1.. positioned ~16 ~ ~ run function kbt:arena/pad/tickets/column

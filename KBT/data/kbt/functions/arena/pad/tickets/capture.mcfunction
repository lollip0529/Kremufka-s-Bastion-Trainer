# The area can contain force-loaded chunks that belong to another pack.
data modify storage kbt:pad mask set value []
scoreboard players set #pad_releasing kbt.settings 0
scoreboard players set #pad_columns kbt.settings 9
function kbt:arena/pad/tickets/column

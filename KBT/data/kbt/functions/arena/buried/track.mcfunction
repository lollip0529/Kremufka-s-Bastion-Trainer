function kbt:arena/buried/read_pos
execute unless score #buried_outside kbt.settings matches 0..1 run function kbt:arena/buried/begin_tracking
scoreboard players operation #buried_min_x kbt.settings < #buried_x kbt.settings
scoreboard players operation #buried_max_x kbt.settings > #buried_x kbt.settings
scoreboard players operation #buried_min_y kbt.settings < #buried_y kbt.settings
scoreboard players operation #buried_max_y kbt.settings > #buried_y kbt.settings
scoreboard players operation #buried_min_z kbt.settings < #buried_z kbt.settings
scoreboard players operation #buried_max_z kbt.settings > #buried_z kbt.settings

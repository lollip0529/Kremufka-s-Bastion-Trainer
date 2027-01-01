execute store result score #rc_stage kbt.settings run data get storage kbt:routes draft.stage
execute store result score #rc_count kbt.settings run execute if data storage kbt:routes draft.stages[]

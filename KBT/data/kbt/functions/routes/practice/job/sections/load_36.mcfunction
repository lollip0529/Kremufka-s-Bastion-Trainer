scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~0 ~64 ~79 ~15 ~79 1000 128 1000 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~64 ~1 ~64 minecraft:air if block 1000 129 1000 minecraft:air positioned 1000 128 1000 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~64 ~1 ~64 ~79 ~15 ~79 1000 129 1000 all store success score #rp_section_same kbt.settings run clone ~64 ~ ~64 ~79 ~1 ~79 1000 128 1000 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~0 ~64 ~79 ~15 ~79 1000 128 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~16 ~64 ~79 ~31 ~79 1000 144 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~16 ~64 ~79 ~31 ~79 1000 144 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~32 ~64 ~79 ~47 ~79 1000 160 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~32 ~64 ~79 ~47 ~79 1000 160 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~48 ~64 ~79 ~63 ~79 1000 176 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~48 ~64 ~79 ~63 ~79 1000 176 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~64 ~64 ~79 ~79 ~79 1000 192 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~64 ~64 ~79 ~79 ~79 1000 192 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~80 ~64 ~79 ~95 ~79 1000 208 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~80 ~64 ~79 ~95 ~79 1000 208 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~96 ~64 ~79 ~111 ~79 1000 224 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~96 ~64 ~79 ~111 ~79 1000 224 1000 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~112 ~64 ~79 ~127 ~79 1000 240 1000 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~112 ~64 ~79 ~127 ~79 1000 240 1000 replace force

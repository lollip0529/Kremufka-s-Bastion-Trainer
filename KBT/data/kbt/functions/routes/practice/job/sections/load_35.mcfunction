scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~0 ~48 ~79 ~15 ~63 1000 128 984 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~64 ~1 ~48 minecraft:air if block 1000 129 984 minecraft:air positioned 1000 128 984 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~64 ~1 ~48 ~79 ~15 ~63 1000 129 984 all store success score #rp_section_same kbt.settings run clone ~64 ~ ~48 ~79 ~1 ~63 1000 128 984 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~0 ~48 ~79 ~15 ~63 1000 128 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~16 ~48 ~79 ~31 ~63 1000 144 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~16 ~48 ~79 ~31 ~63 1000 144 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~32 ~48 ~79 ~47 ~63 1000 160 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~32 ~48 ~79 ~47 ~63 1000 160 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~48 ~48 ~79 ~63 ~63 1000 176 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~48 ~48 ~79 ~63 ~63 1000 176 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~64 ~48 ~79 ~79 ~63 1000 192 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~64 ~48 ~79 ~79 ~63 1000 192 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~80 ~48 ~79 ~95 ~63 1000 208 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~80 ~48 ~79 ~95 ~63 1000 208 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~96 ~48 ~79 ~111 ~63 1000 224 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~96 ~48 ~79 ~111 ~63 1000 224 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~64 ~112 ~48 ~79 ~127 ~63 1000 240 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~64 ~112 ~48 ~79 ~127 ~63 1000 240 984 replace force

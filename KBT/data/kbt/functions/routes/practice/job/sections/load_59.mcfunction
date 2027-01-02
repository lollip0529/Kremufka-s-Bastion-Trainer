scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~0 ~48 ~127 ~15 ~63 1048 128 984 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~112 ~1 ~48 minecraft:air if block 1048 129 984 minecraft:air positioned 1048 128 984 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~112 ~1 ~48 ~127 ~15 ~63 1048 129 984 all store success score #rp_section_same kbt.settings run clone ~112 ~ ~48 ~127 ~1 ~63 1048 128 984 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~0 ~48 ~127 ~15 ~63 1048 128 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~16 ~48 ~127 ~31 ~63 1048 144 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~16 ~48 ~127 ~31 ~63 1048 144 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~32 ~48 ~127 ~47 ~63 1048 160 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~32 ~48 ~127 ~47 ~63 1048 160 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~48 ~48 ~127 ~63 ~63 1048 176 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~48 ~48 ~127 ~63 ~63 1048 176 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~64 ~48 ~127 ~79 ~63 1048 192 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~64 ~48 ~127 ~79 ~63 1048 192 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~80 ~48 ~127 ~95 ~63 1048 208 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~80 ~48 ~127 ~95 ~63 1048 208 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~96 ~48 ~127 ~111 ~63 1048 224 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~96 ~48 ~127 ~111 ~63 1048 224 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~112 ~48 ~127 ~127 ~63 1048 240 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~112 ~48 ~127 ~127 ~63 1048 240 984 replace force

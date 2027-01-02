scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~48 ~0 ~112 ~63 ~15 ~127 984 128 1048 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~48 ~1 ~112 minecraft:air if block 984 129 1048 minecraft:air positioned 984 128 1048 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~48 ~1 ~112 ~63 ~15 ~127 984 129 1048 all store success score #rp_section_same kbt.settings run clone ~48 ~ ~112 ~63 ~1 ~127 984 128 1048 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~48 ~0 ~112 ~63 ~15 ~127 984 128 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~48 ~16 ~112 ~63 ~31 ~127 984 144 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~48 ~16 ~112 ~63 ~31 ~127 984 144 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~48 ~32 ~112 ~63 ~47 ~127 984 160 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~48 ~32 ~112 ~63 ~47 ~127 984 160 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~48 ~48 ~112 ~63 ~63 ~127 984 176 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~48 ~48 ~112 ~63 ~63 ~127 984 176 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~48 ~64 ~112 ~63 ~79 ~127 984 192 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~48 ~64 ~112 ~63 ~79 ~127 984 192 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~48 ~80 ~112 ~63 ~95 ~127 984 208 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~48 ~80 ~112 ~63 ~95 ~127 984 208 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~48 ~96 ~112 ~63 ~111 ~127 984 224 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~48 ~96 ~112 ~63 ~111 ~127 984 224 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~48 ~112 ~112 ~63 ~127 ~127 984 240 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~48 ~112 ~112 ~63 ~127 ~127 984 240 1048 replace force

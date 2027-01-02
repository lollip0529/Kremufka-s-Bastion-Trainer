scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~0 ~96 ~127 ~15 ~111 1048 128 1032 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~112 ~1 ~96 minecraft:air if block 1048 129 1032 minecraft:air positioned 1048 128 1032 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~112 ~1 ~96 ~127 ~15 ~111 1048 129 1032 all store success score #rp_section_same kbt.settings run clone ~112 ~ ~96 ~127 ~1 ~111 1048 128 1032 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~0 ~96 ~127 ~15 ~111 1048 128 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~16 ~96 ~127 ~31 ~111 1048 144 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~16 ~96 ~127 ~31 ~111 1048 144 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~32 ~96 ~127 ~47 ~111 1048 160 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~32 ~96 ~127 ~47 ~111 1048 160 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~48 ~96 ~127 ~63 ~111 1048 176 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~48 ~96 ~127 ~63 ~111 1048 176 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~64 ~96 ~127 ~79 ~111 1048 192 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~64 ~96 ~127 ~79 ~111 1048 192 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~80 ~96 ~127 ~95 ~111 1048 208 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~80 ~96 ~127 ~95 ~111 1048 208 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~96 ~96 ~127 ~111 ~111 1048 224 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~96 ~96 ~127 ~111 ~111 1048 224 1032 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~112 ~96 ~127 ~127 ~111 1048 240 1032 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~112 ~96 ~127 ~127 ~111 1048 240 1032 replace force

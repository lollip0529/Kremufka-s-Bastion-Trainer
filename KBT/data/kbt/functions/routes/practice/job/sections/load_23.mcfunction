scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~0 ~112 ~47 ~15 ~127 968 128 1048 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~32 ~1 ~112 minecraft:air if block 968 129 1048 minecraft:air positioned 968 128 1048 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~32 ~1 ~112 ~47 ~15 ~127 968 129 1048 all store success score #rp_section_same kbt.settings run clone ~32 ~ ~112 ~47 ~1 ~127 968 128 1048 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~0 ~112 ~47 ~15 ~127 968 128 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~16 ~112 ~47 ~31 ~127 968 144 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~16 ~112 ~47 ~31 ~127 968 144 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~32 ~112 ~47 ~47 ~127 968 160 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~32 ~112 ~47 ~47 ~127 968 160 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~48 ~112 ~47 ~63 ~127 968 176 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~48 ~112 ~47 ~63 ~127 968 176 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~64 ~112 ~47 ~79 ~127 968 192 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~64 ~112 ~47 ~79 ~127 968 192 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~80 ~112 ~47 ~95 ~127 968 208 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~80 ~112 ~47 ~95 ~127 968 208 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~96 ~112 ~47 ~111 ~127 968 224 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~96 ~112 ~47 ~111 ~127 968 224 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~112 ~112 ~47 ~127 ~127 968 240 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~112 ~112 ~47 ~127 ~127 968 240 1048 replace force

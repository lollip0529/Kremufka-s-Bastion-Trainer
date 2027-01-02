scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~0 ~48 ~47 ~15 ~63 968 128 984 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~32 ~1 ~48 minecraft:air if block 968 129 984 minecraft:air positioned 968 128 984 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~32 ~1 ~48 ~47 ~15 ~63 968 129 984 all store success score #rp_section_same kbt.settings run clone ~32 ~ ~48 ~47 ~1 ~63 968 128 984 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~0 ~48 ~47 ~15 ~63 968 128 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~16 ~48 ~47 ~31 ~63 968 144 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~16 ~48 ~47 ~31 ~63 968 144 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~32 ~48 ~47 ~47 ~63 968 160 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~32 ~48 ~47 ~47 ~63 968 160 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~48 ~48 ~47 ~63 ~63 968 176 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~48 ~48 ~47 ~63 ~63 968 176 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~64 ~48 ~47 ~79 ~63 968 192 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~64 ~48 ~47 ~79 ~63 968 192 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~80 ~48 ~47 ~95 ~63 968 208 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~80 ~48 ~47 ~95 ~63 968 208 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~96 ~48 ~47 ~111 ~63 968 224 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~96 ~48 ~47 ~111 ~63 968 224 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~112 ~48 ~47 ~127 ~63 968 240 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~112 ~48 ~47 ~127 ~63 968 240 984 replace force

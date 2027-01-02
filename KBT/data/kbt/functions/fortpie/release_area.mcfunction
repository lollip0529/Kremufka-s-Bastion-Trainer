# Rooms placed by older versions or custom templates used the whole 48 by 48 area.
forceload remove ~ ~ ~47 ~47
forceload add 936 936 1063 1063
execute if score #pad_owned kbt.settings matches 1 run forceload add 1960 936 2087 1063
execute if score #lava_owned kbt.settings matches 1 run forceload add 1448 936 1575 1063

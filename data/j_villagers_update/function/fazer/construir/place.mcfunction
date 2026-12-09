playsound block.wood.place neutral @a[distance=..10]

execute if entity @s[tag=j.place.log] run setblock ~ ~ ~ oak_log
execute if entity @s[tag=j.place.plank] run setblock ~ ~ ~ oak_planks
execute if entity @s[tag=j.place.cobble] run setblock ~ ~ ~ cobblestone
execute if entity @s[tag=j.place.air] run setblock ~ ~ ~ air
execute if entity @s[tag=j.place.composter] run setblock ~ ~ ~ composter
execute if entity @s[tag=j.place.wood_slab] run setblock ~ ~ ~ oak_slab
execute if entity @s[tag=j.place.water_leaf] run setblock ~ ~ ~ oak_leaves[persistent=true,waterlogged=true]
execute if entity @s[tag=j.place.farmland] run setblock ~ ~ ~ farmland[moisture=7]
execute if entity @s[tag=j.place.glass] run setblock ~ ~ ~ glass
execute if entity @s[tag=j.place.glass_pane] run setblock ~ ~ ~ glass_pane
execute if entity @s[tag=j.place.chest] run setblock ~ ~ ~ chest
execute if entity @s[tag=j.place.fence] run setblock ~ ~ ~ oak_fence




execute if entity @s[tag=j.place.door] if block ~ ~ ~1 #j_data:can_build_on positioned ~ ~ ~1 unless entity @n[distance=..0.7,tag=j.construcao,tag=!j.place.air] run tag @s add north

execute if entity @s[tag=j.place.door,tag=north] run setblock ~ ~ ~ oak_door[half=lower,facing=north]
execute if entity @s[tag=j.place.door,tag=north] run fill ~ ~1 ~ ~ ~1 ~ oak_door[half=upper,facing=north]

execute if entity @s[tag=j.place.door,tag=!north] run setblock ~ ~ ~ oak_door[half=lower,facing=west]
execute if entity @s[tag=j.place.door,tag=!north] run fill ~ ~1 ~ ~ ~1 ~ oak_door[half=upper,facing=west]

execute if entity @s[tag=j.place.lanter] run setblock ~ ~ ~ lantern[hanging=true]
execute if entity @s[tag=j.place.path] run setblock ~ ~ ~ dirt_path


execute if entity @s[tag=j.place.bed.head] positioned ~ ~ ~1 if entity @n[distance=..1, tag=j.place.bed] at @s run setblock ~ ~ ~ red_bed[part=head,facing=north,occupied=false]
execute if entity @s[tag=j.place.bed.head] positioned ~ ~ ~1 if entity @n[distance=..1, tag=j.place.bed] run setblock ~ ~ ~ red_bed[part=foot,facing=north,occupied=false]

execute if entity @s[tag=j.place.bed.head] positioned ~ ~ ~-1 if entity @n[distance=..1, tag=j.place.bed] at @s run setblock ~ ~ ~ red_bed[part=head,facing=south,occupied=false]
execute if entity @s[tag=j.place.bed.head] positioned ~ ~ ~-1 if entity @n[distance=..1, tag=j.place.bed] run setblock ~ ~ ~ red_bed[part=foot,facing=south,occupied=false]

execute if entity @s[tag=j.place.bed.head] positioned ~1 ~ ~ if entity @n[distance=..1, tag=j.place.bed] at @s run setblock ~ ~ ~ red_bed[part=head,facing=west,occupied=false]
execute if entity @s[tag=j.place.bed.head] positioned ~1 ~ ~ if entity @n[distance=..1, tag=j.place.bed] run setblock ~ ~ ~ red_bed[part=foot,facing=west,occupied=false]

execute if entity @s[tag=j.place.bed.head] positioned ~-1 ~ ~ if entity @n[distance=..1, tag=j.place.bed] at @s run setblock ~ ~ ~ red_bed[part=head,facing=east,occupied=false]
execute if entity @s[tag=j.place.bed.head] positioned ~-1 ~ ~ if entity @n[distance=..1, tag=j.place.bed] run setblock ~ ~ ~ red_bed[part=foot,facing=east,occupied=false]

execute if entity @s[tag=j.place.bed.head] run kill @n[tag=j.construcao.post]

execute unless entity @s[tag=j.place.bancada] run return run kill @s

execute store result storage j:aux bancada int 1 run random value 0..11

execute if data storage j:aux {bancada:0} run setblock ~ ~ ~ stonecutter
execute if data storage j:aux {bancada:1} run setblock ~ ~ ~ cartography_table
execute if data storage j:aux {bancada:2} run setblock ~ ~ ~ fletching_table
execute if data storage j:aux {bancada:3} run setblock ~ ~ ~ smithing_table
execute if data storage j:aux {bancada:4} run setblock ~ ~ ~ grindstone[face=floor]
execute if data storage j:aux {bancada:5} run setblock ~ ~ ~ loom
execute if data storage j:aux {bancada:6} run setblock ~ ~ ~ smoker
execute if data storage j:aux {bancada:7} run setblock ~ ~ ~ blast_furnace
execute if data storage j:aux {bancada:8} run setblock ~ ~ ~ brewing_stand
execute if data storage j:aux {bancada:9} run setblock ~ ~ ~ cauldron
execute if data storage j:aux {bancada:10} run setblock ~ ~ ~ barrel

data remove storage j:aux bancada

kill @s

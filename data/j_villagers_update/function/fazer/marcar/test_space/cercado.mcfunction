execute store result score villagers j.num if entity @e[type=villager,distance=..100]
execute store result score cercados j.num if entity @e[tag=j.cercado,distance=..100]

scoreboard players operation villagers j.num /= 5 j.num

execute if score cercados j.num >= villagers j.num run return fail

execute store result storage j:aux construcao int 1 run random value 0..2
execute unless data storage j:aux {construcao:0} run return fail

execute positioned ~ ~ ~ store result storage j:aux sucess int 1 run function j_villagers_update:fazer/marcar/scanear/macro {in:8}
execute if data storage j:aux {sucess:0} run return fail

summon marker ~ ~ ~ {Tags:["j.construcao","j.place.path"]}

execute positioned ^ ^ ^1 run function j_villagers_update:fazer/marcar/cercado

kill @s
return 1

execute store result score villagers j.num if entity @e[type=villager,distance=..100]
execute store result score fazendas j.num if entity @e[tag=j.fazenda,distance=..100]

scoreboard players operation villagers j.num /= 5 j.num

execute if score fazendas j.num >= villagers j.num run return fail

execute store result storage j:aux construcao int 1 run random value 0..2
execute unless data storage j:aux {construcao:0} run return fail

execute positioned ~ ~ ~ store result storage j:aux sucess int 1 run function j_villagers_update:fazer/marcar/scanear/macro {in:9}
execute if data storage j:aux {sucess:0} run return fail

summon marker ~ ~ ~ {Tags:["j.construcao","j.place.path"]}

execute positioned ^ ^ ^1 run function j_villagers_update:fazer/marcar/fazenda

kill @s
return 1
#execute as @e[sort=random,limit=1,tag=j.lote] at @s rotated as @s run function j_villagers_update:fazer/marcar/escolher_lote
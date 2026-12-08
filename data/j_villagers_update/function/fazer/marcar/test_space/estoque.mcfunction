execute store result score estoques j.num if entity @e[tag=j.estoque,distance=..100]
execute if score estoques j.num matches 1.. run return fail

execute positioned ~ ~ ~ store result storage j:aux sucess int 1 run function j_villagers_update:fazer/marcar/scanear/macro {in:9}
execute if data storage j:aux {sucess:0} run return fail

summon marker ~ ~ ~ {Tags:["j.construcao","j.place.path"]}

execute positioned ^ ^ ^1 run function j_villagers_update:fazer/marcar/estoque

kill @s
return 1
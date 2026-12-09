execute store result score construtores j.num if entity @e[tag=j.construtor,distance=..100]
execute store result score bancada_construtor j.num if entity @e[tag=j.bloco.bancada_construtor,distance=..100]

execute if score construtores j.num >= bancada_construtor j.num run return fail

tag @n[distance=100,tag=j.pedreiro,tag=!j.trocas_travadas] add j.construtor
tag @n[distance=100,tag=j.pedreiro,tag=!j.trocas_travadas,tag=j.construtor] remove j.pedreiro

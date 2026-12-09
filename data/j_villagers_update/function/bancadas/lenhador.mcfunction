execute store result score lenhadores j.num if entity @e[tag=j.construtor,distance=..100]
execute store result score bancada_lenhador j.num if entity @e[tag=j.bloco.bancada_lenhador,distance=..100]

execute if score lenhadores j.num >= bancada_lenhador j.num run return fail

tag @n[distance=100,tag=j.pedreiro,tag=!j.trocas_travadas] add j.lenhador
tag @n[distance=100,tag=j.pedreiro,tag=!j.trocas_travadas,tag=j.lenhador] remove j.pedreiro

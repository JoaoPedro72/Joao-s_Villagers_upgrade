execute if entity @s[tag=j.construtor] run return fail
execute if entity @s[tag=j.lenhador] run return fail

execute if data entity @s[tag=!j.profissao_custom] VillagerData{profession:"minecraft:cleric"} run tag @s add j.clerico
execute if data entity @s[tag=!j.profissao_custom] VillagerData{profession:"minecraft:weaponsmith"} run tag @s add j.ferreiro
execute if data entity @s[tag=!j.profissao_custom] VillagerData{profession:"minecraft:armorer"} run tag @s add j.ferreiro
execute if data entity @s[tag=!j.profissao_custom] VillagerData{profession:"minecraft:toolsmith"} run tag @s add j.ferreiro
execute if data entity @s[tag=!j.profissao_custom] VillagerData{profession:"minecraft:librarian"} run tag @s add j.bibliotecario
execute if data entity @s[tag=!j.profissao_custom] VillagerData{profession:"minecraft:butcher"} run tag @s add j.acougueiro
execute if data entity @s[tag=!j.profissao_custom] VillagerData{profession:"minecraft:leatherworker"} run tag @s add j.coureiro
execute if data entity @s[tag=!j.profissao_custom] VillagerData{profession:"minecraft:farmer"} run tag @s add j.fazendeiro
execute if data entity @s[tag=!j.profissao_custom] VillagerData{profession:"minecraft:shepherd"} run tag @s add j.pastor
execute if data entity @s[tag=!j.profissao_custom] VillagerData{profession:"minecraft:mason"} run tag @s add j.pedreiro


tag @s add j.possui_profissao

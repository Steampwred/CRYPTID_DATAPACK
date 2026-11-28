##fram
data merge entity @s[tag=!init] {item:{id:potion,components:{"minecraft:custom_model_data":1388},count:1},teleport_duration:5}
execute as @e[type=item_display, sort=nearest,limit=1, tag=boss.shockwave1,tag=!init] run execute store result entity @s item.components."minecraft:potion_contents".custom_color int 1 run scoreboard players get .explod cryptid.anitimer
#execute store result score @s[tag=!init] cryptid.random run random value 1..2
tag @s[tag=!init] add init


## model animations
#execute if score @s cryptid.timer matches -20..0 run tp @s ~ ~ ~ ~ ~


##fx and 
execute if score @s cryptid.timer matches -3 run particle minecraft:explosion ~ ~-5 ~ 9 1 9 0.1 200


## End
execute if score @s cryptid.timer matches ..-25 at @s run tp @s ~ ~-0.3 ~
execute if score @s cryptid.timer matches ..-30 at @s run tp @s ~ ~-0.4 ~
execute if score @s cryptid.timer matches ..-40 at @s run tp @s ~ ~-0.5 ~

execute if score @s cryptid.timer matches -60 run kill @s
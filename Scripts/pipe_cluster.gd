extends Node2D

@export var speed = 60

#180
@export var space: = 12*6
@export var top_length = 60
@export var bot_length = 10

func easy_resize(size:int):
	resize(size, 180-space-size)

func resize(top_size:int, bot_size:int):
	$Pipes/Top.resize(top_size, true)
	$Pipes/Bot.resize(bot_size, false)

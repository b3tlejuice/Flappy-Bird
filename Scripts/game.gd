extends Node

@onready var menu = $Menu
var map_scene = preload("res://Scenes/map.tscn")
var map: Node2D

func _on_menu_load_map() -> void:
	menu.switch_visibility()
	if map:
		map.unpause_game()
		if not map.game_over_flag:
			return
		map.queue_free()
	map = map_scene.instantiate()
	map.connect("game_over", Callable(self, "_on_game_over"))
	call_deferred("add_child", map)
	map.start_game()

func _on_game_over():
	$Menu.switch_visibility()

func _input(event: InputEvent) -> void:
	if not map:
		return
	if not event.is_action_pressed("ui_cancel") or map.game_over_flag:
		return
	if map.paused:
		$Menu.switch_visibility()
		map.unpause_game()
	else:
		$Menu.switch_visibility()
		map.pause_game()

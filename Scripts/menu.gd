extends Control

signal load_map

func _on_button_play_pressed() -> void:
	emit_signal("load_map")

func switch_visibility():
	self.visible = not self.visible

extends Node2D

var pipe_cluster_scene = preload("res://Scenes/pipe_cluster.tscn")
var score:int = 0
var paused:bool = false
var game_over_flag:bool = false
signal game_over

func update_score():
	$Score.text = "Score: "+str(score)

func spawn_pipes():
	var pipe_cluster: Node2D = pipe_cluster_scene.instantiate()
	pipe_cluster.position = $Spawnpoint.position
	pipe_cluster.easy_resize(randi_range(20, 90))
	call_deferred("add_child", pipe_cluster)

func _on_cleaner_body_entered(body: Node2D) -> void:
	if body.has_method("get_listen_spawner_call"):
		if not body.get_listen_spawner_call():
			return
		body.get_parent().get_parent().queue_free()

func _on_trigger_body_entered(body: Node2D) -> void:
	if body.has_method("get_listen_spawner_call"):
		if not body.get_listen_spawner_call():
			return
		spawn_pipes()

func _on_scorer_body_entered(body: Node2D) -> void:
	if body.has_method("get_listen_spawner_call"):
		if not body.get_listen_spawner_call():
			return
		score += 1
		update_score()

func _on_bird_smashed() -> void:
	pause_game()
	game_over_flag = true
	emit_signal("game_over")

func change_score_visibility():
	$Score.visible = not $Score.visible

func pause_game():
	paused = true
	change_score_visibility()
	get_tree().paused = true

func unpause_game():
	paused = false
	change_score_visibility()
	get_tree().paused = false

func start_game():
	spawn_pipes()

extends CharacterBody2D

@export var gravity: float = 6
@export var speed: float = 150

signal smashed

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("jump"):
		if velocity.y < 0:
			velocity.y = velocity.y - speed/1.25
		else:
			velocity.y = -speed
	
	velocity.y = move_toward(velocity.y, speed, gravity)
	velocity.x = 0
	$Body.rotation = lerp($Body.rotation, velocity.y/speed * deg_to_rad(45), 0.5)
	
	move_and_collide(velocity * delta)
	
func _on_area_2d_body_entered(_body: Node2D) -> void:
	emit_signal("smashed")

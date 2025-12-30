extends CharacterBody2D

@export var speed:int = 60
@export var pipe_length: int = 40
@export var reversed: bool = false
@export var moving:bool = false
@export var listen_spawner_call: bool = false

func get_listen_spawner_call():
	return listen_spawner_call

func resize(size:int, reverse:bool):
	var pos_mult = 1 - int(reverse)*2
	$Mesh_Body.mesh.size.y = size
	$Mesh_Body.position.y = -size / 2.0 * pos_mult
	$CollisionShape_Body.shape.size.y = size
	$CollisionShape_Body.position.y = -size / 2.0 * pos_mult
	$Mesh_Head.position.y = -size * pos_mult
	$CollisionShape_Head.position.y = -size * pos_mult
	pipe_length = size
	reversed = reverse

func _physics_process(delta: float) -> void:
	if not moving:
		return
	velocity.x = -speed
	move_and_collide(velocity * delta)

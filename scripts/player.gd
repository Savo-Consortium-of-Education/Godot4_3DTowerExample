extends Node3D

@onready var main_camera: Camera3D = %MainCamera

var projectile_scene = preload("res://scenes/projectile.tscn")

const force = 1000;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("fire"):
		print("Fire!")
		fire()
		
func fire():
	var projectile = projectile_scene.instantiate()

	# Add to current scene
	get_tree().current_scene.add_child(projectile)

	# Spawn from gun position
	projectile.global_position = main_camera.global_position + Vector3(0, 1, 0)
	
	var body = projectile.get_node("RigidBody3D")

	var direction = -main_camera.global_transform.basis.z.normalized()

	body.apply_central_impulse(direction * force)

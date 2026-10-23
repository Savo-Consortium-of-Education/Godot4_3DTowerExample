extends Node3D

@onready var main_camera: Camera3D = %MainCamera
@onready var projectile_label: Label = %ProjectileLabel
@onready var game_manager: Node = %GameManager

var projectile_scene = preload("res://scenes/projectile.tscn")

const max_projectiles = 3;
const force = 1000;

var current_projectiles = max_projectiles;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_projectiles = max_projectiles;
	update_projectile_label()
	
func update_projectile_label() -> void:
	projectile_label.text = "Projectiles: " + str(current_projectiles)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("fire"):
		print("Fire!")
		fire()
		
func fire():
	# early out if there are no projectiles left
	if current_projectiles <= 0:
		return
	# subtract one from the amount of projectiles
	current_projectiles -= 1
	update_projectile_label()
	
	if current_projectiles <= 0:
		game_manager.last_projectile_fired()
	
	# instantiate projectile
	var projectile = projectile_scene.instantiate()
	projectile.add_to_group("projectiles")

	# Add to current scene
	get_tree().current_scene.add_child(projectile)

	# Spawn from gun position
	projectile.global_position = main_camera.global_position + Vector3(0, 1, 0)
	
	# calculat the direction and apply impulse force
	var body = projectile.get_node("RigidBody3D")

	var direction = -main_camera.global_transform.basis.z.normalized()

	body.apply_central_impulse(direction * force)

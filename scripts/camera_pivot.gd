extends Node3D

@export var rotation_speed := 0.01
@export var min_pitch := -80.0
@export var max_pitch := 80.0

@export var zoom_speed := 1.0
@export var min_zoom := 3.0
@export var max_zoom := 20.0

@export var shake_strength := 0.15
@export var shake_fade := 5.0

var shake_amount := 0.0
var start_position: Vector3
@onready var camera_shake: Node3D = $CameraShake
@onready var camera: Camera3D = %MainCamera

var pitch := 0.0

func _ready() -> void:
	start_position = camera_shake.position

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.is_action_pressed("camera_rotate"):

		# Horizontal rotation around tower
		rotate_y(-event.relative.x * rotation_speed)

		# Vertical camera tilt
		pitch -= event.relative.y * rotation_speed
		pitch = clamp(
			pitch,
			deg_to_rad(min_pitch),
			deg_to_rad(max_pitch)
		)

		rotation.x = pitch
		
	elif event.is_action_pressed("camera_zoom_in"):
		zoom(-zoom_speed)

	elif event.is_action_pressed("camera_zoom_out"):
		zoom(zoom_speed)
		
func zoom(amount: float):
	camera.position.z = clamp(
		camera.position.z + amount,
		min_zoom,
		max_zoom
	)
	
func _process(delta: float) -> void:
	shake_amount = lerp(shake_amount, 0.0, shake_fade * delta)

	camera_shake.position = start_position + Vector3(
		randf_range(-shake_amount, shake_amount),
		randf_range(-shake_amount, shake_amount),
		0
	)
	
func shake(amount: float):
	shake_amount = shake_strength * amount

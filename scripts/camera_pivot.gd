extends Node3D

@export var rotation_speed := 0.01
@export var min_pitch := -80.0
@export var max_pitch := 80.0

@export var zoom_speed := 1.0
@export var min_zoom := 3.0
@export var max_zoom := 20.0

@onready var camera: Camera3D = $MainCamera

var pitch := 0.0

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

extends Node3D

@export var rotation_speed := 0.01
@export var min_pitch := -80.0
@export var max_pitch := 80.0

var pitch := 0.0

func _unhandled_input(event):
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

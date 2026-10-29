extends Node3D

@onready var explosion: CPUParticles3D = $Explosion
@onready var smoke: CPUParticles3D = $Smoke

var camera_pivot: Node3D

func fire() -> void:
	camera_pivot.shake(3.0)
	explosion.restart()

func _on_explosion_finished() -> void:
	smoke.restart()

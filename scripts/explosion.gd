extends Node3D

@onready var explosion: CPUParticles3D = $Explosion
@onready var smoke: CPUParticles3D = $Smoke

func fire() -> void:
	explosion.restart()

func _on_explosion_finished() -> void:
	smoke.restart()

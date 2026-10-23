extends Node3D

@export var fall_height := -1.0

@onready var body: RigidBody3D = $RigidBody3D

@export var score: int;

var original_y = 0;

func has_fallen() -> bool:
	#has fallen a specified amount
	var current_y = body.global_position.y;
	return current_y - original_y < fall_height;
	
func has_tipped_over() -> bool:
	# has the block tipped over
	var up = global_transform.basis.y
	return up.dot(Vector3.UP) < 0.7

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	original_y = body.global_position.y
	add_to_group("tower_blocks")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

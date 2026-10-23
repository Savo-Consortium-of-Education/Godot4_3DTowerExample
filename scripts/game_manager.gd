extends Node

@onready var game_over_label: Label = %GameOverLabel
@onready var score_label: Label = %ScoreLabel
@onready var player: Node3D = %Player
@onready var game_over_timer: Timer = $GameOverTimer

const win_treshold = 0.7

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	
	if Input.is_action_just_pressed("reset_game"):
		get_tree().reload_current_scene()
	
	if get_tree() == null:
		return
		
	var blocks = get_tree().get_nodes_in_group("tower_blocks")
	var total_block_amount : float = blocks.size()
	
	var current_score : int = 0;
	
	# calculate fallen blocks and score
	var num_blocks_fallen : float = 0;
	for b in blocks:
		if b.has_fallen():
			num_blocks_fallen += 1
			current_score += b.score
			
	# set score label
	score_label.text = "Score: " + str(current_score)
	
	# end game if the set percentage amount of blocks have fallen
	if num_blocks_fallen / total_block_amount > win_treshold:
		end_game()
	elif player.current_projectiles <= 0 && game_over_timer.paused:
		game_over_timer.start()
	
func _on_game_over_timer_timeout() -> void:
	end_game()
	

func end_game() -> void:
	game_over_label.visible = true

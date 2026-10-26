extends CanvasLayer

@onready var victory_screen: ColorRect = $VictoryScreen

@export var stars: Array[Node]

func _ready() -> void:
	victory_screen.visible = false
	for i in range(stars.size()):
		stars[i].visible = false

func show_victory_screen(num_stars: int) -> void:
	print("Show Victory Screen")
	
	victory_screen.visible = true
	for i in range(num_stars):
		stars[i].visible = true
	

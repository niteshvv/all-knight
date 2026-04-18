extends Node

var coins_count = 0
var score = 0
var lives = 5

@onready var coins_hud: Label = $"../CanvasLayer/Control/HBoxContainer/CoinsHud/Label"
@onready var score_hud: Label = $"../CanvasLayer/Control2/HBoxContainer/ScoreHud/Label"
@onready var hearts_container: HBoxContainer = $"../CanvasLayer/Control3/HBoxContainer"
@onready var coins_points: Label = $coins_points
@onready var pause_menu: CanvasLayer = $"PauseMenu/CanvasLayer"

func _ready():
	update_score()
	update_coins()
	
func _process(delta: float) -> void:
	coins_points.text = "You've collected "+ str(coins_count) +" coins\nand scored "+ str(score) +" points"
	if Input.is_action_just_pressed("pause"):
		if get_tree().paused:
			pause_menu.hide_menu()
		else:
			pause_menu.show_menu()

func update_score():
	score_hud.text = "Score: " + str(score)

func update_coins():
	coins_hud.text = str(coins_count)
	
func player_killed():
	lives-=lives
	hearts_container.remove_heart()

func add_life():
	lives+=lives
	hearts_container.add_heart()
	
func add_score(amount: int):
	score += amount
	update_score()

func add_coins():
	coins_count+=1
	update_coins()
	add_score(200)
	
func killed_enemy():
	add_score(500)
	
func freed_knight():
	add_score(500)

func freed_prince():
	add_score(1000)

func killed_boss():
	add_score(1000)

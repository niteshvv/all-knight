extends Node

var coins_count = 0
var score = 0

var is_gameover = false

@onready var coins_hud: Label = $"../CanvasLayer/Control/HBoxContainer/CoinsHud/Label"
@onready var score_hud: Label = $"../CanvasLayer/Control2/HBoxContainer/ScoreHud/Label"
@onready var hearts_container: HBoxContainer = $"../CanvasLayer/Control3/HBoxContainer"
@onready var coins_points: Label = $coins_points
@onready var pause_menu: CanvasLayer = $"PauseMenu/CanvasLayer"
@onready var game_over: CanvasLayer = $"GameOver/CanvasLayer"

func _ready():
	update_score()
	update_coins()
	
func _process(delta: float) -> void:
	coins_points.text = "You've collected "+ str(coins_count) +" coins\nand scored "+ str(score) +" points"
	if Input.is_action_just_pressed("pause") && !is_gameover:
		if get_tree().paused:
			pause_menu.hide_menu()
		else:
			pause_menu.show_menu()

func update_score():
	score_hud.text = "Score: " + str(score)

func update_coins():
	coins_hud.text = str(coins_count)
	
func player_killed():
	GlobalScript.lives-=1
	hearts_container.remove_heart()

func add_life():
	GlobalScript.lives+=1
	hearts_container.add_heart()

func player_dead():
	game_over.show_game_over()
	is_gameover = true
	
func add_score(amount: int):
	score += amount
	update_score()

func add_coins():
	coins_count+=1
	update_coins()
	add_score(200)

func get_coins():
	return coins_count

func get_score():
	return score
	
func killed_enemy():
	add_score(500)
	
func freed_knight():
	add_score(500)

func freed_prince():
	add_score(1000)

func killed_boss():
	add_score(1000)

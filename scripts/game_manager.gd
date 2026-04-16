extends Node

var coins_count = 0
var score = 0
@onready var coins_hud: Control = $"../CanvasLayer/Control/HBoxContainer/CoinsHud/Label"
@onready var score_hud: Control = $"../CanvasLayer/Control2/HBoxContainer/ScoreHud/Label"

func update_score():
	score_hud.text = "Score: " + str(score)

func update_coins():
	coins_hud.text = str(coins_count)

func add_coins():
	coins_count+=1
	score+=200
	update_coins()
	update_score()
	
func killed_enemy():
	score+=500
	update_score()
	
func freed_knight():
	score+=500
	update_score()

func freed_prince():
	score+=1000
	update_score()

func killed_boss():
	score+=1000
	update_score()

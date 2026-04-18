extends CanvasLayer
@onready var canvas_layer: CanvasLayer = $"../../../CanvasLayer"
@onready var final_coins_label: Label = $final_coins_label
@onready var final_score_label: Label = $final_score_label
@onready var game_manager: Node = $"../.."


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false

func show_game_over():
	visible = true
	canvas_layer.visible = false
	final_coins_label.text = "Coins: "+str(game_manager.get_coins())
	final_score_label.text = "Score: "+str(game_manager.get_score())
	get_tree().paused = true
	GameOverSound.play()


func _on_retry_button_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
	GlobalScript.reset()


func _on_main_menu_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")

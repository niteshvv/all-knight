extends CanvasLayer

@export var resume_button: Button
@export var restart_button: Button

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = false

func show_menu():
	visible = true
	get_tree().paused = true

func hide_menu():
	visible = false
	get_tree().paused = false

func _on_resume_button_pressed() -> void:
	hide_menu()

func _on_restart_button_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_main_menu_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
	Music.stop()
	StartMusic.play()

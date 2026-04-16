extends Area2D

@onready var interactable: Area2D = $Interactable
@onready var label: Label = $Label
@onready var game_manager: Node = %GameManager

var knight_interacted = false
var prince_interacted = false

func _ready() -> void:
	interactable.interacted.connect(_on_interacted)

func _on_interacted():
	label.visible = !label.visible
	if is_in_group("Knights") && !knight_interacted:
		game_manager.freed_knight()
		knight_interacted = true
	if is_in_group("Prince") && !prince_interacted:
		game_manager.freed_prince()
		prince_interacted = true

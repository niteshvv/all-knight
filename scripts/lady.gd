extends Area2D

@onready var interactable: Area2D = $Interactable
@onready var label: Label = $Label

func _ready() -> void:
	interactable.interacted.connect(_on_interacted)

func _on_interacted():
	label.visible = !label.visible

extends Area2D

@onready var interactable: Area2D = $Interactable
@onready var label: Label = $Label
@onready var sword: Area2D = $Sword
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D


func _ready() -> void:
	interactable.interacted.connect(_on_interacted)

func _on_interacted():
	label.visible = !label.visible

func _process(_delta):
	if sword == null:
		animated_sprite.flip_h = true
		label.text = "The Excalibur!\nIt chose you!"

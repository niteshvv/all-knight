extends Node2D
@onready var killzone: Area2D = $Killzone
@onready var lava_label: Label = $"../../Label/lava_label"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	killzone.killed_by_lava.connect(_on_kill)


func _on_kill():
	lava_label.text = "Fun Fact: People rode dinos\nbefore horses were invented"

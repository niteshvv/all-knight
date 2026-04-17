extends HBoxContainer

@onready var heart_template: Control = $Lives



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	heart_template.visible = false
	
	for i in range(5):
		add_heart()

func add_heart():
	var heart = heart_template.duplicate()
	heart.visible = true
	add_child(heart)

func remove_heart():
	var hearts = get_children()
	if hearts.size() <= 1:
		return
	
	hearts[-1].queue_free()

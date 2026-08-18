extends Area2D

@export var float_strength := 200.0
@export var float_speed := 3.0

var bodies_inside: Array[CharacterBody2D] = []

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		bodies_inside.append(body)

func _on_body_exited(body: Node2D) -> void:
	if body is CharacterBody2D:
		bodies_inside.erase(body)

func _physics_process(delta: float) -> void:
	for body in bodies_inside:
		var floating_force = sin(Time.get_ticks_msec() / 1000.0 * float_speed)

		body.velocity.y = -floating_force * float_strength

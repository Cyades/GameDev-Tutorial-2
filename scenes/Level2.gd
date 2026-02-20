extends Node

func _process(delta: float) -> void:
	if has_node("GreenShip"):
		if $GreenShip.global_position.y > 700:
			get_tree().reload_current_scene()

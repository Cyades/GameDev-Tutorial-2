extends Node

func _process(delta: float) -> void:
	if has_node("BlueShip"):
		if $BlueShip.global_position.y > 700:
			get_tree().reload_current_scene()

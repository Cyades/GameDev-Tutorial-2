extends Node

func _process(delta: float) -> void:
	if has_node("BlueShip"):
		var pos = $BlueShip.global_position
		
		if pos.y > 700 or pos.y < -100 or pos.x < -100 or pos.x > 1250:
			get_tree().reload_current_scene()

extends Area2D

func _on_ObjectiveArea_body_entered(body):
	if body.name == "BlueShip" or body.name == "GreenShip":
		print("Objective Reached!")
		if get_tree().current_scene.name == "MainLevel":
			get_tree().change_scene_to_file("res://scenes/Level2.tscn")
		else:
			print("Kamu Menang! Level 2 Selesai!")
			get_tree().change_scene_to_file("res://scenes/MainLevel.tscn")

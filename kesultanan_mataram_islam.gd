extends Node3D

var speed := 0.01

func _input(event):
	# Untuk PC (mouse)
	if event is InputEventMouseMotion and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		rotate_y(-event.relative.x * speed)

	# Untuk HP (touch drag)
	if event is InputEventScreenDrag:
		rotate_y(-event.relative.x * speed)


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://option_mataram.tscn")

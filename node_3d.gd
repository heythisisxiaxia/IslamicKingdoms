extends Node3D

var speed = 0.01

func _unhandled_input(event):
	if event is InputEventMouseMotion and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		rotate_y(-event.relative.x * speed)

	if event is InputEventScreenDrag:
		rotate_y(-event.relative.x * speed)

	print(event)

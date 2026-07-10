extends Control

var click_count = 0

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu_control.tscn")

func _on_islam_pressed() -> void:
	get_tree().change_scene_to_file("res://option_islam.tscn")

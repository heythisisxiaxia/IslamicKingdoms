extends Control

var click_count = 0

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://option.tscn")

func _on_pasai_pressed() -> void:
	get_tree().change_scene_to_file("res://option_pasai.tscn")

func _on_malaka_pressed() -> void:
	get_tree().change_scene_to_file("res://option_malaka.tscn")

func _on_demak_pressed() -> void:
	get_tree().change_scene_to_file("res://option_demak.tscn")

func _on_mataram_islam_pressed() -> void:
	get_tree().change_scene_to_file("res://option_mataram.tscn")

func _on_banten_pressed() -> void:
	get_tree().change_scene_to_file("res://option_banten.tscn")

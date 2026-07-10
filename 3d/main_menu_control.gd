extends Control

var click_count = 0

func _on_start_pressed() -> void:
	print("STARTTT") # DEBUG
	click_count += 1
	
	if click_count == 1:
		get_node("Control/Bunny").play_wave()
		
	elif click_count == 2:
		get_tree().change_scene_to_file("res://main.tscn")

func _on_explore_pressed() -> void:
		get_node("Control/Bunny").play_excited()
		print("EXPLORE") # debug
		get_node("Control/Bunny").play_excited()

func _on_setting_pressed() -> void:
	get_node("Control/Bunny").play_eat()

func _on_exit_pressed() -> void:
	get_node("Control/Bunny").play_sad()
	await get_tree().create_timer(1.5).timeout
	get_tree().quit()

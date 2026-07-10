extends Control

var click_count = 0
var is_bgm_on = true
@onready var music_btn: TextureButton = $Control/Music

func _ready():
	if Bgm.stream_paused:
		is_bgm_on = false
	else:
		is_bgm_on = true
	
	update_music_ui()

	
func update_music_ui():
	if is_bgm_on:
		music_btn.texture_normal = preload("res://music.png")
	else:
		music_btn.texture_normal = preload("res://music.png")
		
func _on_start_pressed() -> void:
	print("STARTTT") # DEBUG
	click_count += 1
	
	if click_count == 1:
		get_node("Control/Ruru").play_wave()
		
	elif click_count == 2:
		get_tree().change_scene_to_file("res://map.tscn")

func _on_explore_pressed() -> void:
	print("EXPLORE") # debug
	click_count += 1

	if click_count == 1:
		get_node("Control/Ruru").play_excited()
		
	elif click_count == 2:
		get_tree().change_scene_to_file("res://option.tscn")

func _on_exit_pressed() -> void:
	get_node("Control/Ruru").play_sad()
	await get_tree().create_timer(1.5).timeout
	get_tree().quit()

func _on_info_pressed() -> void:
	print("INFO RATU") # debug
	click_count += 1
	if click_count == 1:
		get_node("Control/Ruru").play_eat()
		
	elif click_count == 2:
		get_tree().change_scene_to_file("res://info.tscn")

func _on_music_pressed() -> void:
	is_bgm_on = !is_bgm_on
	
	if is_bgm_on:
		Bgm.stream_paused = false
	else:
		Bgm.stream_paused = true
		
	update_music_ui()

extends Control
var click_count = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	Bgm.stream_paused = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_demak_pressed() -> void:
	get_tree().change_scene_to_file("res://cerita_demak.tscn")

func _on_mataram_islam_pressed() -> void:
	get_tree().change_scene_to_file("res://cerita_mataram.tscn")

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu_control.tscn")

func _on_banten_pressed() -> void:
	get_tree().change_scene_to_file("res://cerita_banten.tscn")

func _on_samudera_pasai_pressed() -> void:
	get_tree().change_scene_to_file("res://cerita_pasai.tscn")

func _on_malaka_pressed() -> void:
	get_tree().change_scene_to_file("res://cerita_malaka.tscn")

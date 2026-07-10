extends Control
var click_count = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu_control.tscn")

func _on_istana_pressed() -> void:
	get_tree().change_scene_to_file("res://istana_malaka_3d.tscn")

func _on_malik_pressed() -> void:
	get_tree().change_scene_to_file("res://sultan_malik_3d.tscn")

func _on_koin_pressed() -> void:
	get_tree().change_scene_to_file("res://koin_pasai_3d.tscn")

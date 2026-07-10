extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_agung_pressed() -> void:
	get_tree().change_scene_to_file("res://raden_patah_3d.tscn")

func _on_istana_pressed() -> void:
	get_tree().change_scene_to_file("res://istana_demak_3d.tscn")

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://option_islam.tscn")

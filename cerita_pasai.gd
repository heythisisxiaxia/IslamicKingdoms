extends Control

@onready var dialogue_sound = $DialogueSound
var click_count = 0
var dialog_index = 0
var current_tween
@onready var ruru = $Ruru
@onready var talk_timer = $Ruru/TalkTimer

var ruru_frames = [
	preload("res://bunnytalk1-1.png"),
	preload("res://bunnytalk2-1.png")
]

var frame_index = 0

var dialogs = [
	"Halo teman-teman! Aku Ruru!🐰",
	"Aku mau cerita tentang Kesultanan Samudera Pasai!",
	"Samudera Pasai adalah kerajaan Islam pertama di Indonesia loh!",
	"Kerajaan ini ada di Aceh 📍",
	"Raja pertamanya bernama Sultan Malik Al-Saleh 👑",
	"Beliau adalah raja yang baik dan bijaksana ✨",
	"Di Samudera Pasai, orang-orang sudah berdagang!",
	"Mereka jual beli barang dengan kapal 🚢",
	"Wah, seru ya!",
	"Hebatnya lagi, mereka sudah punya uang sendiri loh!",
	"Mereka pakai koin emas untuk bertransaksi 🪙",
	"Jadi kalau mau beli sesuatu, pakai koin!",
	"Pintar ya mereka!",
	"Selain itu, Samudera Pasai juga menyebarkan agama Islam 🕌",
	"Banyak orang belajar agama di sana ✨",
	"Hebat ya kerajaan ini!",
	"Yuk kita lanjut ke cerita berikutnya!",
]

func _ready():
	$Teks.text = dialogs[dialog_index]
	
	Bgm.stream_paused = true
	
	if dialog_index < dialog_sounds.size():
		dialogue_sound.stream = dialog_sounds[dialog_index]
		dialogue_sound.play()
		
	$Pop.visible = false

func _on_ruru_pressed():
	dialog_index += 1
	
	if dialog_index < dialogs.size():
		update_content()
	else:
		return

#show buat 1 image
func show_image_with_pop(texture):
	if current_tween:
		current_tween.kill()
		
	$Pop.texture = texture
	$Pop.visible = true
	
	$Pop.scale = Vector2(0.3, 0.3)
	$Pop.modulate.a = 0
	
	current_tween = create_tween()
	current_tween.tween_property($Pop, "modulate:a", 1, 0.2)
	current_tween.tween_property($Pop, "scale", Vector2(1.2, 1.2), 0.2)
	current_tween.tween_property($Pop, "scale", Vector2(1, 1), 0.1)

#hide 1 image
func hide_image():
	if not $Pop.visible:
		return
		
	var tween = create_tween()
	tween.tween_property($Pop, "modulate:a", 0, 0.2)
	await tween.finished
	$Pop.visible = false

#hide all image
func hide_all_images():
	$Pop.visible = false

func update_content():
	talk_timer.start()
	$Teks.text = dialogs[dialog_index]
	
	hide_all_images()
	
	hide_image()

	if dialog_index == 1:
		show_image_with_pop(preload("res://pasai1.png"))
	elif dialog_index == 2:
		show_image_with_pop(preload("res://pasai2.png"))
	elif dialog_index == 3:
		show_image_with_pop(preload("res://pasai3.png"))
	elif dialog_index == 4:
		show_image_with_pop(preload("res://pasai4.png"))
	elif dialog_index == 5:
		show_image_with_pop(preload("res://pasai5.png"))
	elif dialog_index == 6:
		show_image_with_pop(preload("res://pasai6.png"))
	elif dialog_index == 7:
		show_image_with_pop(preload("res://pasai7.png"))
	elif dialog_index == 9:
		show_image_with_pop(preload("res://pasai8a.png"))
	elif dialog_index == 10:
		show_image_with_pop(preload("res://pasai8.png"))
	elif dialog_index == 11:
		show_image_with_pop(preload("res://pasai9.png"))
	elif dialog_index == 13:
		show_image_with_pop(preload("res://pasai10.png"))
	elif dialog_index == 14:
		show_image_with_pop(preload("res://pasai11.png"))
	elif dialog_index == 16:
		show_image_with_pop(preload("res://pasai12.png"))
	
	if dialog_index < dialog_sounds.size():
		dialogue_sound.stream = dialog_sounds[dialog_index]
		dialogue_sound.play()
		
func _on_lanjut_pressed() -> void:
	get_tree().change_scene_to_file("res://map.tscn")

func _on_kembali_pressed() -> void:
	get_tree().change_scene_to_file("res://map.tscn")

func next_dialog():
	if dialog_index < dialogs.size():
		$Label.text = dialogs[dialog_index]
		dialog_index += 1
	else:
		return  # stop di dialog terakhir

var dialog_sounds = [
	preload("res://a1-1.mp3"),
	preload("res://a1-2.mp3"),
	preload("res://a1-3.mp3"),
	preload("res://a1-4.mp3"),
	preload("res://a1-5.mp3"),
	preload("res://a1-6.mp3"),
	preload("res://a1-7.mp3"),
	preload("res://a1-8.mp3"),
	preload("res://a1-9.mp3"),
	preload("res://a1-10.mp3"),
	preload("res://a1-11.mp3"),
	preload("res://a1-12.mp3"),
	preload("res://a1-13.mp3"),
	preload("res://a1-14.mp3"),
	preload("res://a1-15.mp3"),
	preload("res://a1-16.mp3"),
	preload("res://a1-17.mp3"),
]

func _on_TalkTimer_timeout():
	frame_index = (frame_index + 1) % ruru_frames.size()
	ruru.texture = ruru_frames[frame_index]

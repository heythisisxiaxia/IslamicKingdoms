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
	"Hai hai hai! Ketemu aku lagi nih!🐰",
	"Sekarang aku mau cerita tentang Kesultanan Malaka!",
	"Dulu, kerajaan ini berdiri di Pulau Sumatera loh! 📍",
	"Tepatnya sebelum pindah ke Malaka!",
	"Pendiri kerajaan ini bernama Sultan Iskandar Shah 👑",
	"Beliau adalah raja yang pintar dan berani ✨",
	"Setelah itu, Malaka jadi kerajaan besar!",
	"Banyak kapal datang dari jauh 🚢",
	"Pelabuhannya pun ramai sekali!",
	"Wah, seperti pasar besar ya!",
	"Orang-orang dari berbagai negara datang ke sana!",
	"Mereka berdagang dan bertemu teman baru 😊",
	"Malaka juga menyebarkan agama Islam 🕌",
	"Banyak orang belajar dan jadi lebih baik ✨",
	"Ada juga peninggalan keren dari Malaka!",
	"Seperti benteng dan bangunan bersejarah 🏰",
	"Wah, hebat sekali ya!",
	"Yuk yuk yuk! Kita lanjut ke cerita berikutnya!",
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
		show_image_with_pop(preload("res://malaka1.png"))
	elif dialog_index == 2:
		show_image_with_pop(preload("res://malaka2.png"))
	elif dialog_index == 3:
		show_image_with_pop(preload("res://malaka3.png"))
	elif dialog_index == 4:
		show_image_with_pop(preload("res://malaka4.png"))
	elif dialog_index == 5:
		show_image_with_pop(preload("res://malaka5.png"))
	elif dialog_index == 6:
		show_image_with_pop(preload("res://malaka6.png"))
	elif dialog_index == 7:
		show_image_with_pop(preload("res://malaka7.png"))
	elif dialog_index == 8:
		show_image_with_pop(preload("res://malaka8.png"))
	elif dialog_index == 9:
		show_image_with_pop(preload("res://malaka9.png"))
	elif dialog_index == 10:
		show_image_with_pop(preload("res://malaka10.png"))
	elif dialog_index == 11:
		show_image_with_pop(preload("res://malaka11.png"))
	elif dialog_index == 12:
		show_image_with_pop(preload("res://malaka12.png"))
	elif dialog_index == 13:
		show_image_with_pop(preload("res://malaka13.png"))
	elif dialog_index == 15:
		show_image_with_pop(preload("res://malaka14.png"))
	elif dialog_index == 17:
		show_image_with_pop(preload("res://malaka15.png"))
	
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
	preload("res://a2-1.mp3"),
	preload("res://a2-2.mp3"),
	preload("res://a2-3.mp3"),
	preload("res://a2-4.mp3"),
	preload("res://a2-5.mp3"),
	preload("res://a2-6.mp3"),
	preload("res://a2-7.mp3"),
	preload("res://a2-8.mp3"),
	preload("res://a2-9.mp3"),
	preload("res://a2-10.mp3"),
	preload("res://a2-11.mp3"),
	preload("res://a2-12.mp3"),
	preload("res://a2-13.mp3"),
	preload("res://a2-14.mp3"),
	preload("res://a2-15.mp3"),
	preload("res://a2-16.mp3"),
	preload("res://a2-17.mp3"),
	preload("res://a2-18.mp3"),
]

func _on_TalkTimer_timeout():
	frame_index = (frame_index + 1) % ruru_frames.size()
	ruru.texture = ruru_frames[frame_index]

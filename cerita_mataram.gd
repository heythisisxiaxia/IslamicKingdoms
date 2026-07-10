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
	"Sekarang aku mau cerita tentang Kesultanan Mataram Islam!",
	"Kerajaan ini ada di Pulau Jawa loh! 📍",
	"Tepatnya di daerah Yogyakarta dan sekitarnya!",
	"Pendiri kerajaan ini adalah Panembahan Senopati 👑",
	"Beliau adalah pemimpin yang kuat dan cerdas! ✨",
	"Tapiii, raja yang paling terkenal adalah Sultan Agung loh! 👑✨",
	"Beliau sangat hebat dan bijaksana!",
	"Mataram jadi kerajaan besar di Jawa!",
	"Banyak wilayah yang berhasil ditaklukkan! ⚔️",
	"Wah, hebat banget ya!",
	"Mataram juga punya budaya yang keren banget!",
	"Seperti batik dan seni wayang 🎭",
	"Sampai sekarang masih ada loh!",
	"Kerajaan ini juga menyebarkan agama Islam 🕌",
	"Banyak orang belajar dengan damai 😊",
	"Ada juga makam raja-raja di Imogiri 🏰",
	"Itu jadi peninggalan bersejarah!",
	"Wah, keren banget ya!",
	"Yuk lanjut ke cerita berikutnya!",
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
		show_image_with_pop(preload("res://mataram1.png"))
	elif dialog_index == 2:
		show_image_with_pop(preload("res://mataram2.png"))
	elif dialog_index == 3:
		show_image_with_pop(preload("res://mataram3.png"))
	elif dialog_index == 4:
		show_image_with_pop(preload("res://mataram4.png"))
	elif dialog_index == 5:
		show_image_with_pop(preload("res://mataram5.png"))
	elif dialog_index == 6:
		show_image_with_pop(preload("res://mataram6.png"))
	elif dialog_index == 7:
		show_image_with_pop(preload("res://mataram7.png"))
	elif dialog_index == 8:
		show_image_with_pop(preload("res://mataram8.png"))
	elif dialog_index == 9:
		show_image_with_pop(preload("res://mataram9.png"))
	elif dialog_index == 12:
		show_image_with_pop(preload("res://mataram10.png"))
	elif dialog_index == 14:
		show_image_with_pop(preload("res://mataram11.png"))
	elif dialog_index == 15:
		show_image_with_pop(preload("res://mataram12.png"))
	elif dialog_index == 16:
		show_image_with_pop(preload("res://mataram13.png"))
	elif dialog_index == 19:
		show_image_with_pop(preload("res://mataram14.png"))
	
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
	preload("res://a4-1.mp3"),
	preload("res://a4-2.mp3"),
	preload("res://a4-3.mp3"),
	preload("res://a4-4.mp3"),
	preload("res://a4-5.mp3"),
	preload("res://a4-6.mp3"),
	preload("res://a4-7.mp3"),
	preload("res://a4-8.mp3"),
	preload("res://a4-9.mp3"),
	preload("res://a4-10.mp3"),
	preload("res://a4-11.mp3"),
	preload("res://a4-12.mp3"),
	preload("res://a4-13.mp3"),
	preload("res://a4-14.mp3"),
	preload("res://a4-15.mp3"),
	preload("res://a4-16.mp3"),
	preload("res://a4-17.mp3"),
	preload("res://a4-18.mp3"),
	preload("res://a4-19.mp3"),
	preload("res://a4-20.mp3"),
]

func _on_TalkTimer_timeout():
	frame_index = (frame_index + 1) % ruru_frames.size()
	ruru.texture = ruru_frames[frame_index]

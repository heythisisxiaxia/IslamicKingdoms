extends TextureRect

@export var idle_texture: Texture
@export var wave_texture: Texture
@export var excited_texture: Texture
@export var sad_texture: Texture
@export var eat_texture: Texture

func play_wave():
	texture = wave_texture
	await get_tree().create_timer(1.5).timeout
	texture = idle_texture

func play_excited():
	texture = excited_texture
	await get_tree().create_timer(1.5).timeout
	texture = idle_texture
	
func play_sad():
	texture = sad_texture
	await get_tree().create_timer(1.5).timeout
	texture = idle_texture

func play_eat():
	texture = eat_texture
	await get_tree().create_timer(1.5).timeout
	texture = idle_texture
